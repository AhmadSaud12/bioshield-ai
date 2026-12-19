"""Risk scoring service with rule-based and XGBoost models."""

import os
import pickle
from typing import Dict, List, Optional, Tuple

import numpy as np
import pandas as pd
from datetime import datetime

from ..config import MLConfig, RiskThresholds
from ..features.engineering import FeatureEngineer
from . import FarmLog, HistoricalBaseline, RiskLevel, RiskScore


class RuleBasedChecker:
    """Rule-based risk assessment with configurable thresholds."""

    def __init__(self, thresholds: Optional[RiskThresholds] = None):
        self.thresholds = thresholds or RiskThresholds()

    def check(
        self,
        feed_intake_delta: float,
        water_consumption_delta: float,
        mortality_rate: float,
        disinfection_compliance: float,
        visitor_frequency: float,
    ) -> Tuple[float, List[str]]:
        """
        Apply rule-based checks and return penalty score and violations.

        Returns:
            Tuple of (penalty_score 0-40, list_of_violations)
        """
        penalty = 0.0
        violations = []

        if mortality_rate >= self.thresholds.mortality_rate_critical:
            penalty += 15.0
            violations.append(f"CRITICAL: mortality_rate={mortality_rate:.4f} exceeds {self.thresholds.mortality_rate_critical}")
        elif mortality_rate >= self.thresholds.mortality_rate_warning:
            penalty += 8.0
            violations.append(f"WARNING: mortality_rate={mortality_rate:.4f} exceeds {self.thresholds.mortality_rate_warning}")

        if feed_intake_delta <= -self.thresholds.feed_intake_drop_critical:
            penalty += 12.0
            violations.append(f"CRITICAL: feed_intake_delta={feed_intake_delta:.2%} drops below -{self.thresholds.feed_intake_drop_critical:.0%}")
        elif feed_intake_delta <= -self.thresholds.feed_intake_drop_warning:
            penalty += 6.0
            violations.append(f"WARNING: feed_intake_delta={feed_intake_delta:.2%} drops below -{self.thresholds.feed_intake_drop_warning:.0%}")

        if water_consumption_delta <= -self.thresholds.water_consumption_drop_critical:
            penalty += 10.0
            violations.append(f"CRITICAL: water_consumption_delta={water_consumption_delta:.2%} drops below -{self.thresholds.water_consumption_drop_critical:.0%}")
        elif water_consumption_delta <= -self.thresholds.water_consumption_drop_warning:
            penalty += 5.0
            violations.append(f"WARNING: water_consumption_delta={water_consumption_delta:.2%} drops below -{self.thresholds.water_consumption_drop_warning:.0%}")

        if disinfection_compliance < self.thresholds.disinfection_compliance_min:
            penalty += 8.0
            violations.append(f"WARNING: disinfection_compliance={disinfection_compliance:.2%} below {self.thresholds.disinfection_compliance_min:.0%}")

        if visitor_frequency > self.thresholds.visitor_frequency_max:
            penalty += 5.0
            violations.append(f"WARNING: visitor_frequency={visitor_frequency} exceeds {self.thresholds.visitor_frequency_max}")

        return min(penalty, 40.0), violations


class XGBoostRiskModel:
    """XGBoost model wrapper for advanced risk scoring."""

    def __init__(self, config: Optional[MLConfig] = None):
        self.config = config or MLConfig()
        self.model = None
        self.feature_importances_ = None
        self._is_fitted = False

    def fit(self, X: pd.DataFrame, y: np.ndarray) -> "XGBoostRiskModel":
        """Train the XGBoost model."""
        try:
            from xgboost import XGBRegressor
        except ImportError:
            raise ImportError("xgboost is required. Install with: pip install xgboost")

        feature_cols = [c for c in X.columns if c != "shed_id"]
        X_train = X[feature_cols].values

        self.model = XGBRegressor(**self.config.xgb_params)
        self.model.fit(X_train, y)
        self.feature_importances_ = dict(zip(feature_cols, self.model.feature_importances_))
        self._is_fitted = True
        return self

    def predict(self, X: pd.DataFrame) -> np.ndarray:
        """Predict risk scores."""
        if not self._is_fitted:
            raise RuntimeError("Model is not trained. Call fit() or load() first.")
        feature_cols = list(self.feature_importances_.keys())
        X_pred = X[feature_cols].values if isinstance(X, pd.DataFrame) else X
        return self.model.predict(X_pred)

    def get_feature_contributions(self, X: pd.DataFrame) -> List[Dict[str, float]]:
        """Get per-feature contributions for explainability."""
        if not self._is_fitted:
            raise RuntimeError("Model is not trained.")

        feature_cols = list(self.feature_importances_.keys())
        contributions = []
        for _, row in X.iterrows():
            contrib = {}
            for feat in feature_cols:
                base_imp = self.feature_importances_.get(feat, 0)
                val = row[feat]
                contrib[feat] = float(base_imp * abs(val))
            contributions.append(contrib)
        return contributions

    def save(self, path: str) -> None:
        """Serialize model to disk."""
        os.makedirs(os.path.dirname(path) if os.path.dirname(path) else ".", exist_ok=True)
        with open(path, "wb") as f:
            pickle.dump({
                "model": self.model,
                "feature_importances": self.feature_importances_,
                "config": self.config,
            }, f)

    def load(self, path: str) -> "XGBoostRiskModel":
        """Deserialize model from disk."""
        with open(path, "rb") as f:
            data = pickle.load(f)
        self.model = data["model"]
        self.feature_importances_ = data["feature_importances"]
        self.config = data.get("config", self.config)
        self._is_fitted = True
        return self


class RiskScoringService:
    """Main risk scoring service combining rules + XGBoost."""

    def __init__(self, config: Optional[MLConfig] = None, model_path: Optional[str] = None):
        self.config = config or MLConfig()
        self.feature_engineer = FeatureEngineer(self.config.features)
        self.rule_checker = RuleBasedChecker(self.config.risk_thresholds)
        self.xgb_model = XGBoostRiskModel(self.config)

        if model_path and os.path.exists(model_path):
            self.xgb_model.load(model_path)
        elif os.path.exists(self.config.model_path):
            self.xgb_model.load(self.config.model_path)

    def score(
        self,
        shed_id: str,
        logs: List[FarmLog],
        baseline: Optional[HistoricalBaseline] = None,
    ) -> RiskScore:
        """Compute risk score for a shed on a given day."""
        features_df = self.feature_engineer.build_feature_vector(logs, baseline)
        features = features_df.iloc[0]

        rule_penalty, violations = self.rule_checker.check(
            feed_intake_delta=features["feed_intake_delta"],
            water_consumption_delta=features["water_consumption_delta"],
            mortality_rate=features["mortality_rate"],
            disinfection_compliance=features["disinfection_compliance"],
            visitor_frequency=features["visitor_frequency"],
        )

        if self.xgb_model._is_fitted:
            ml_score = float(self.xgb_model.predict(features_df)[0])
            contributions = self.xgb_model.get_feature_contributions(features_df)[0]
        else:
            ml_score = self._heuristic_score(features)
            contributions = {k: abs(v) for k, v in features.items()}

        raw_score = min(100, max(0, ml_score * 0.6 + rule_penalty + ml_score * 0.4))

        risk_level = self._classify_risk(raw_score)

        contributing_factors = sorted(
            [{"factor": k, "contribution": round(v, 4)} for k, v in contributions.items()],
            key=lambda x: x["contribution"],
            reverse=True,
        )[:5]

        return RiskScore(
            shed_id=shed_id,
            date=logs[-1].timestamp.date().isoformat() if logs else datetime.now().date().isoformat(),
            score=round(raw_score, 2),
            risk_level=risk_level,
            contributing_factors=contributing_factors,
            rule_violations=violations,
        )

    def _heuristic_score(self, features: pd.Series) -> float:
        """Heuristic fallback when no trained model is available."""
        score = 0.0
        if features["mortality_rate"] > 0.03:
            score += 30 * features["mortality_rate"] / 0.05
        if features["feed_intake_delta"] < -0.2:
            score += 25 * abs(features["feed_intake_delta"]) / 0.3
        if features["water_consumption_delta"] < -0.15:
            score += 20 * abs(features["water_consumption_delta"]) / 0.25
        if features["disinfection_compliance"] < 0.8:
            score += 15 * (1 - features["disinfection_compliance"]) / 0.2
        if features["visitor_frequency"] > 5:
            score += 10 * min(features["visitor_frequency"] / 10, 1)
        return min(score, 100)

    def _classify_risk(self, score: float) -> RiskLevel:
        """Classify numeric score into risk level."""
        if score >= 75:
            return RiskLevel.CRITICAL
        elif score >= 50:
            return RiskLevel.HIGH
        elif score >= 25:
            return RiskLevel.MEDIUM
        return RiskLevel.LOW

    def train(self, logs: List[FarmLog], targets: np.ndarray, baselines: dict) -> dict:
        """Train the XGBoost model on labeled data."""
        X = self.feature_engineer.build_training_features(logs, baselines)
        self.xgb_model.fit(X, targets)
        predictions = self.xgb_model.predict(X)

        mse = float(np.mean((predictions - targets) ** 2))
        mae = float(np.mean(np.abs(predictions - targets)))

        return {
            "mse": mse,
            "rmse": float(np.sqrt(mse)),
            "mae": mae,
            "feature_importances": self.xgb_model.feature_importances_,
        }

    def save_model(self, path: Optional[str] = None) -> str:
        """Save the trained model."""
        save_path = path or self.config.model_path
        self.xgb_model.save(save_path)
        return save_path
