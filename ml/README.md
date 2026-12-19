# BioShield-AI ML/Analytics Module

Machine learning and analytics service for biosecurity risk assessment and contact tracing in poultry farming operations.

## Overview

This module provides:

1. **Risk Scoring Service** - Daily risk scores (0-100) per shed using rule-based checks + XGBoost
2. **Contact Tracing Service** - NetworkX-based exposure analysis through movement events
3. **Feature Engineering** - Automated feature extraction from farm logs
4. **Synthetic Data Generation** - Demo data for testing without real farm data
5. **Model Evaluation** - Comprehensive metrics and explainability

## Installation

```bash
pip install -r requirements.txt
```

## Quick Start

### Training the Model

```bash
python scripts/train_model.py --mode train --sheds 15 --days 60 --output models/risk_model.joblib
```

### Running the Demo

```bash
python scripts/train_model.py --mode demo
```

### Full Pipeline

```bash
python scripts/train_model.py --mode all
```

## API Usage

### Risk Scoring

```python
from bioshield_ml.config import MLConfig
from bioshield_ml.models.risk_scoring import RiskScoringService
from bioshield_ml.data.synthetic import FarmLogGenerator, BaselineGenerator
from bioshield_ml.utils.explainability import ExplainabilityEngine

# Initialize service
config = MLConfig()
service = RiskScoringService(config, model_path="models/risk_model.joblib")

# Generate or load farm logs
farm_gen = FarmLogGenerator(seed=42)
logs = farm_gen.generate_logs(shed_id="SHED_001", num_days=30)

baseline_gen = BaselineGenerator(seed=42)
baseline = baseline_gen.generate_baseline("SHED_001")

# Get risk score
result = service.score("SHED_001", logs[-12:], baseline)

print(f"Score: {result.score}/100")
print(f"Risk Level: {result.risk_level.value}")
print(f"Top factors: {result.contributing_factors}")

# Get human-readable explanation
explanation = ExplainabilityEngine.build_explanation(
    score=result.score,
    risk_level=result.risk_level.value,
    contributing_factors=result.contributing_factors,
    rule_violations=result.rule_violations,
)
print(ExplainabilityEngine.format_score_card(explanation))
```

### Contact Tracing

```python
from bioshield_ml.data.synthetic import MovementEventGenerator
from bioshield_ml.models.contact_tracing import ContactTracingService
from bioshield_ml.config import ContactTracingConfig

# Generate movement events
event_gen = MovementEventGenerator(seed=42)
events = event_gen.generate_events(num_sheds=5, num_workers=10, num_days=7)

# Build graph and trace exposure
config = ContactTracingConfig(max_hops=3, time_window_hours=72)
service = ContactTracingService(config)
service.build_graph(events)

exposures = service.find_exposed_entities(
    source_entity_type="shed",
    source_entity_id="SHED_000",
)

for exp in exposures:
    print(f"{exp.entity_type}:{exp.entity_id} "
          f"score={exp.exposure_score:.3f}, hops={exp.hop_distance}")
```

### Async Contact Tracing (Celery Integration)

```python
import asyncio
from bioshield_ml.models.contact_tracing import ContactTracingService

service = ContactTracingService()

# Use in Celery task or async worker
exposures = await service.async_find_exposed(
    events=movement_events,
    source_entity_type="shed",
    source_entity_id="SHED_001",
)
```

### Synthetic Data Generation

```python
from bioshield_ml.data.synthetic import (
    FarmLogGenerator,
    MovementEventGenerator,
    BaselineGenerator,
    TrainingDataGenerator,
)

# Farm logs with anomaly injection
farm_gen = FarmLogGenerator(seed=42)
logs = farm_gen.generate_logs(
    shed_id="SHED_001",
    num_days=30,
    anomaly_days=[25, 26, 27, 28, 29]  # Last 5 days show anomalies
)

# Movement events
event_gen = MovementEventGenerator(seed=42)
events = event_gen.generate_events(num_sheds=5, num_workers=10)

# Baselines
baseline_gen = BaselineGenerator(seed=42)
baselines = baseline_gen.generate_baselines(["SHED_001", "SHED_002"])

# Complete training set with labels
training_gen = TrainingDataGenerator(seed=42)
logs, targets, baselines = training_gen.generate_training_set(
    num_sheds=15, num_days=60
)
```

## Feature Engineering

The following features are computed from farm logs:

| Feature | Description |
|---------|-------------|
| `feed_intake_delta` | Deviation from baseline feed consumption (%) |
| `water_consumption_delta` | Deviation from baseline water usage (%) |
| `mortality_rate` | Deaths / total birds (7-day rolling) |
| `disinfection_compliance` | Ratio of disinfection events completed |
| `visitor_frequency` | Average daily visitor count |
| `historical_baseline` | Baseline health score from historical data |

## Model Details

### Risk Scoring Architecture

```
                   ┌─────────────────┐
                   │   Farm Logs     │
                   └────────┬────────┘
                            │
                   ┌────────▼────────┐
                   │   Feature Eng.  │
                   └────────┬────────┘
                            │
              ┌─────────────┴─────────────┐
              │                           │
     ┌────────▼────────┐        ┌────────▼────────┐
     │  Rule-Based     │        │    XGBoost      │
     │  Checker        │        │    Model        │
     │  (penalty 0-40) │        │  (score 0-100)  │
     └────────┬────────┘        └────────┬────────┘
              │                           │
              └─────────────┬─────────────┘
                            │
                   ┌────────▼────────┐
                   │  Combined Score │
                   │  (0-100 scale)  │
                   └─────────────────┘
```

### Rule-Based Thresholds

| Metric | Warning | Critical |
|--------|---------|----------|
| Mortality Rate | > 2% | > 5% |
| Feed Intake Drop | > 15% | > 30% |
| Water Consumption Drop | > 10% | > 25% |
| Disinfection Compliance | < 80% | - |
| Visitor Frequency | > 10/day | - |

### XGBoost Parameters

```python
{
    "n_estimators": 100,
    "max_depth": 5,
    "learning_rate": 0.1,
    "objective": "reg:squarederror",
    "random_state": 42,
}
```

## Project Structure

```
ml/
├── README.md
├── requirements.txt
├── scripts/
│   └── train_model.py
└── bioshield_ml/
    ├── __init__.py
    ├── config.py
    ├── models/
    │   ├── __init__.py
    │   ├── models.py
    │   ├── risk_scoring.py
    │   └── contact_tracing.py
    ├── features/
    │   ├── __init__.py
    │   └── engineering.py
    ├── data/
    │   ├── __init__.py
    │   └── synthetic.py
    ├── evaluation/
    │   ├── __init__.py
    │   └── metrics.py
    └── utils/
        ├── __init__.py
        └── explainability.py
```

## Model Evaluation

Run comprehensive evaluation:

```python
from bioshield_ml.evaluation.metrics import ModelEvaluator

evaluator = ModelEvaluator()
results = evaluator.full_evaluation(y_true, y_pred, feature_importances)

# Metrics include:
# - Regression: MSE, RMSE, MAE, R², MAPE
# - Classification: Precision, Recall, F1 at thresholds 50 and 75
# - Risk Levels: Per-level classification report
```

## License

Internal use only - BioShield-AI
