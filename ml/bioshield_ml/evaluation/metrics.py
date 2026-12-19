"""Model evaluation and metrics for BioShield-AI."""

import numpy as np
from typing import Dict, List, Optional, Tuple
from sklearn.metrics import (
    mean_squared_error,
    mean_absolute_error,
    r2_score,
    precision_score,
    recall_score,
    f1_score,
    confusion_matrix,
    classification_report,
)


class ModelEvaluator:
    """Evaluates risk scoring model performance."""

    @staticmethod
    def regression_metrics(y_true: np.ndarray, y_pred: np.ndarray) -> Dict[str, float]:
        """Compute regression metrics."""
        return {
            "mse": float(mean_squared_error(y_true, y_pred)),
            "rmse": float(np.sqrt(mean_squared_error(y_true, y_pred))),
            "mae": float(mean_absolute_error(y_true, y_pred)),
            "r2": float(r2_score(y_true, y_pred)),
            "mape": float(np.mean(np.abs((y_true - y_pred) / np.maximum(y_true, 1))) * 100),
        }

    @staticmethod
    def classification_metrics(
        y_true: np.ndarray,
        y_pred: np.ndarray,
        threshold: float = 50.0,
    ) -> Dict[str, any]:
        """Compute classification metrics at a given risk threshold."""
        y_true_binary = (y_true >= threshold).astype(int)
        y_pred_binary = (y_pred >= threshold).astype(int)

        return {
            "precision": float(precision_score(y_true_binary, y_pred_binary, zero_division=0)),
            "recall": float(recall_score(y_true_binary, y_pred_binary, zero_division=0)),
            "f1": float(f1_score(y_true_binary, y_pred_binary, zero_division=0)),
            "confusion_matrix": confusion_matrix(y_true_binary, y_pred_binary).tolist(),
            "threshold": threshold,
        }

    @staticmethod
    def risk_level_metrics(
        y_true: np.ndarray,
        y_pred: np.ndarray,
    ) -> Dict[str, any]:
        """Evaluate risk level classification (low/medium/high/critical)."""
        def to_level(score):
            if score >= 75:
                return 3  # critical
            elif score >= 50:
                return 2  # high
            elif score >= 25:
                return 1  # medium
            return 0  # low

        y_true_levels = np.array([to_level(s) for s in y_true])
        y_pred_levels = np.array([to_level(s) for s in y_pred])

        level_names = ["low", "medium", "high", "critical"]
        report = classification_report(
            y_true_levels, y_pred_levels,
            target_names=level_names,
            output_dict=True,
            zero_division=0,
        )

        return {
            "classification_report": report,
            "confusion_matrix": confusion_matrix(y_true_levels, y_pred_levels).tolist(),
            "accuracy": float(np.mean(y_true_levels == y_pred_levels)),
        }

    @staticmethod
    def evaluate_feature_importance(
        feature_importances: Dict[str, float],
        feature_names: Optional[List[str]] = None,
    ) -> List[Dict[str, any]]:
        """Rank and evaluate feature importances."""
        sorted_features = sorted(
            feature_importances.items(),
            key=lambda x: x[1],
            reverse=True,
        )
        total = sum(v for _, v in sorted_features) or 1.0

        return [
            {"feature": name, "importance": value, "relative": value / total}
            for name, value in sorted_features
        ]

    @staticmethod
    def full_evaluation(
        y_true: np.ndarray,
        y_pred: np.ndarray,
        feature_importances: Optional[Dict[str, float]] = None,
    ) -> Dict[str, any]:
        """Run complete model evaluation."""
        results = {
            "regression": ModelEvaluator.regression_metrics(y_true, y_pred),
            "classification_50": ModelEvaluator.classification_metrics(y_true, y_pred, 50),
            "classification_75": ModelEvaluator.classification_metrics(y_true, y_pred, 75),
            "risk_levels": ModelEvaluator.risk_level_metrics(y_true, y_pred),
        }

        if feature_importances:
            results["feature_ranking"] = ModelEvaluator.evaluate_feature_importance(
                feature_importances
            )

        return results


class ContactTracingEvaluator:
    """Evaluates contact tracing performance."""

    @staticmethod
    def coverage_score(
        found_exposures: List[str],
        actual_exposures: List[str],
    ) -> Dict[str, float]:
        """Compute coverage metrics for contact tracing."""
        found_set = set(found_exposures)
        actual_set = set(actual_exposures)

        true_positives = len(found_set & actual_set)
        false_positives = len(found_set - actual_set)
        false_negatives = len(actual_set - found_set)

        precision = true_positives / (true_positives + false_positives) if (true_positives + false_positives) > 0 else 0
        recall = true_positives / (true_positives + false_negatives) if (true_positives + false_negatives) > 0 else 0
        f1 = 2 * precision * recall / (precision + recall) if (precision + recall) > 0 else 0

        return {
            "precision": precision,
            "recall": recall,
            "f1": f1,
            "true_positives": true_positives,
            "false_positives": false_positives,
            "false_negatives": false_negatives,
        }

    @staticmethod
    def hop_accuracy(
        predicted_hops: Dict[str, int],
        actual_hops: Dict[str, int],
    ) -> Dict[str, float]:
        """Evaluate hop distance accuracy."""
        common = set(predicted_hops.keys()) & set(actual_hops.keys())
        if not common:
            return {"mae": float("inf"), "exact_match_rate": 0.0}

        errors = [abs(predicted_hops[k] - actual_hops[k]) for k in common]
        exact_matches = sum(1 for e in errors if e == 0)

        return {
            "mae": float(np.mean(errors)),
            "exact_match_rate": exact_matches / len(common),
            "within_1_hop": sum(1 for e in errors if e <= 1) / len(common),
        }
