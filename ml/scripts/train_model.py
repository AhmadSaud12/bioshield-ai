"""Training script for BioShield-AI risk scoring model."""

import argparse
import json
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from bioshield_ml.config import MLConfig
from bioshield_ml.data.synthetic import TrainingDataGenerator
from bioshield_ml.evaluation.metrics import ModelEvaluator
from bioshield_ml.models.risk_scoring import RiskScoringService
from bioshield_ml.utils.explainability import ExplainabilityEngine


def train_model(
    num_sheds: int = 15,
    num_days: int = 60,
    output_path: str = "models/risk_model.joblib",
    seed: int = 42,
) -> dict:
    """Train the risk scoring model on synthetic data."""
    print(f"Generating synthetic training data ({num_sheds} sheds, {num_days} days)...")
    generator = TrainingDataGenerator(seed=seed)
    logs, targets, baselines = generator.generate_training_set(num_sheds, num_days)

    print(f"Generated {len(logs)} log entries with {len(targets)} labels")

    config = MLConfig()
    service = RiskScoringService(config)

    print("Training XGBoost model...")
    train_results = service.train(logs, targets, baselines)

    print(f"Training complete. RMSE: {train_results['rmse']:.4f}, MAE: {train_results['mae']:.4f}")

    print("Running evaluation...")
    from bioshield_ml.features.engineering import FeatureEngineer
    engineer = FeatureEngineer(config.features)
    X = engineer.build_training_features(logs, baselines)
    predictions = service.xgb_model.predict(X)

    eval_results = ModelEvaluator.full_evaluation(
        targets, predictions, train_results["feature_importances"]
    )

    print(f"R² Score: {eval_results['regression']['r2']:.4f}")
    print(f"Risk Level Accuracy: {eval_results['risk_levels']['accuracy']:.2%}")

    os.makedirs(os.path.dirname(output_path) or ".", exist_ok=True)
    service.save_model(output_path)
    print(f"Model saved to {output_path}")

    return {
        "training": train_results,
        "evaluation": eval_results,
        "model_path": output_path,
    }


def demo_scoring(model_path: str = "models/risk_model.joblib") -> None:
    """Run a demo scoring session."""
    from bioshield_ml.data.synthetic import FarmLogGenerator, BaselineGenerator

    print("\n" + "=" * 60)
    print("BioShield-AI Risk Scoring Demo")
    print("=" * 60)

    config = MLConfig()
    service = RiskScoringService(config, model_path=model_path if os.path.exists(model_path) else None)

    farm_gen = FarmLogGenerator(seed=123)
    baseline_gen = BaselineGenerator(seed=123)

    shed_ids = ["SHED_DEMO_001", "SHED_DEMO_002"]

    for shed_id in shed_ids:
        is_anomaly = "002" in shed_id
        anomaly_days = list(range(25, 30)) if is_anomaly else []

        logs = farm_gen.generate_logs(
            shed_id=shed_id,
            num_days=30,
            anomaly_days=anomaly_days,
        )
        baseline = baseline_gen.generate_baseline(shed_id)

        recent_logs = logs[-12:]
        result = service.score(shed_id, recent_logs, baseline)

        explanation = ExplainabilityEngine.build_explanation(
            score=result.score,
            risk_level=result.risk_level.value,
            contributing_factors=result.contributing_factors,
            rule_violations=result.rule_violations,
        )

        print(ExplainabilityEngine.format_score_card(explanation))


def demo_contact_tracing() -> None:
    """Run a demo contact tracing session."""
    from bioshield_ml.data.synthetic import MovementEventGenerator
    from bioshield_ml.models.contact_tracing import ContactTracingService

    print("\n" + "=" * 60)
    print("BioShield-AI Contact Tracing Demo")
    print("=" * 60)

    event_gen = MovementEventGenerator(seed=456)
    events = event_gen.generate_events(
        num_sheds=5,
        num_workers=8,
        num_equipment=6,
        num_days=7,
        events_per_day=25,
    )

    print(f"Generated {len(events)} movement events")

    service = ContactTracingService()
    service.build_graph(events)

    source_shed = "SHED_000"
    print(f"\nTracing exposure from {source_shed}...")

    exposures = service.find_exposed_entities("shed", source_shed)

    print(f"Found {len(exposures)} potentially exposed entities:")
    for exp in exposures[:10]:
        print(f"  - {exp.entity_type}:{exp.entity_id} "
              f"(score={exp.exposure_score:.3f}, hops={exp.hop_distance})")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="BioShield-AI Model Training")
    parser.add_argument("--mode", choices=["train", "demo", "all"], default="all")
    parser.add_argument("--sheds", type=int, default=15)
    parser.add_argument("--days", type=int, default=60)
    parser.add_argument("--output", type=str, default="models/risk_model.joblib")
    parser.add_argument("--seed", type=int, default=42)

    args = parser.parse_args()

    if args.mode in ("train", "all"):
        results = train_model(args.sheds, args.days, args.output, args.seed)

    if args.mode in ("demo", "all"):
        demo_scoring(args.output)
        demo_contact_tracing()
