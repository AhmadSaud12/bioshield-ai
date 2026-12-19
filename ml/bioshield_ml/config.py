"""Configuration for BioShield-AI ML services."""

from dataclasses import dataclass, field
from typing import Dict, List


@dataclass
class RiskThresholds:
    """Configurable thresholds for rule-based risk checks."""
    mortality_rate_critical: float = 0.05
    mortality_rate_warning: float = 0.02
    feed_intake_drop_critical: float = 0.30
    feed_intake_drop_warning: float = 0.15
    water_consumption_drop_critical: float = 0.25
    water_consumption_drop_warning: float = 0.10
    disinfection_compliance_min: float = 0.80
    visitor_frequency_max: int = 10


@dataclass
class ContactTracingConfig:
    """Configuration for contact tracing graph traversal."""
    max_hops: int = 3
    time_window_hours: int = 72
    exposure_decay_per_hop: float = 0.5
    min_exposure_score: float = 0.1


@dataclass
class FeatureConfig:
    """Feature engineering configuration."""
    features: List[str] = field(default_factory=lambda: [
        "feed_intake_delta",
        "water_consumption_delta",
        "mortality_rate",
        "disinfection_compliance",
        "visitor_frequency",
        "historical_baseline",
    ])
    lookback_days: int = 7


@dataclass
class MLConfig:
    """Main ML configuration."""
    risk_thresholds: RiskThresholds = field(default_factory=RiskThresholds)
    contact_tracing: ContactTracingConfig = field(default_factory=ContactTracingConfig)
    features: FeatureConfig = field(default_factory=FeatureConfig)
    model_path: str = "models/risk_model.joblib"
    xgb_params: Dict = field(default_factory=lambda: {
        "n_estimators": 100,
        "max_depth": 5,
        "learning_rate": 0.1,
        "objective": "reg:squarederror",
        "random_state": 42,
    })
