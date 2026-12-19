"""Feature engineering module for BioShield-AI risk scoring."""

import numpy as np
import pandas as pd
from typing import List, Optional
from datetime import datetime, timedelta

from ..config import FeatureConfig
from . import FarmLog, HistoricalBaseline


class FeatureEngineer:
    """Engineers features from farm logs and baselines."""

    def __init__(self, config: Optional[FeatureConfig] = None):
        self.config = config or FeatureConfig()

    def compute_feed_intake_delta(
        self, logs: List[FarmLog], baseline: Optional[HistoricalBaseline] = None
    ) -> float:
        """Compute feed intake deviation from baseline or previous period."""
        if not logs:
            return 0.0
        recent = [l.feed_intake for l in sorted(logs, key=lambda x: x.timestamp)[-3:]]
        current_avg = np.mean(recent)

        if baseline and baseline.avg_feed_intake > 0:
            return (current_avg - baseline.avg_feed_intake) / baseline.avg_feed_intake

        if len(logs) > 3:
            previous = [l.feed_intake for l in sorted(logs, key=lambda x: x.timestamp)[:-3]]
            prev_avg = np.mean(previous[-3:]) if previous else current_avg
            if prev_avg > 0:
                return (current_avg - prev_avg) / prev_avg
        return 0.0

    def compute_water_consumption_delta(
        self, logs: List[FarmLog], baseline: Optional[HistoricalBaseline] = None
    ) -> float:
        """Compute water consumption deviation."""
        if not logs:
            return 0.0
        recent = [l.water_consumption for l in sorted(logs, key=lambda x: x.timestamp)[-3:]]
        current_avg = np.mean(recent)

        if baseline and baseline.avg_water_consumption > 0:
            return (current_avg - baseline.avg_water_consumption) / baseline.avg_water_consumption

        if len(logs) > 3:
            previous = [l.water_consumption for l in sorted(logs, key=lambda x: x.timestamp)[:-3]]
            prev_avg = np.mean(previous[-3:]) if previous else current_avg
            if prev_avg > 0:
                return (current_avg - prev_avg) / prev_avg
        return 0.0

    def compute_mortality_rate(self, logs: List[FarmLog]) -> float:
        """Compute mortality rate from recent logs."""
        if not logs:
            return 0.0
        recent = sorted(logs, key=lambda x: x.timestamp)[-7:]
        total_birds = sum(l.bird_count for l in recent)
        total_deaths = sum(l.mortality_count for l in recent)
        return total_deaths / total_birds if total_birds > 0 else 0.0

    def compute_disinfection_compliance(self, logs: List[FarmLog]) -> float:
        """Compute disinfection compliance ratio."""
        if not logs:
            return 1.0
        recent = sorted(logs, key=lambda x: x.timestamp)[-7:]
        compliant = sum(1 for l in recent if l.disinfection_done)
        return compliant / len(recent)

    def compute_visitor_frequency(self, logs: List[FarmLog]) -> float:
        """Compute average daily visitor count."""
        if not logs:
            return 0.0
        recent = sorted(logs, key=lambda x: x.timestamp)[-7:]
        return np.mean([l.visitor_count for l in recent])

    def compute_historical_baseline(
        self, logs: List[FarmLog], baseline: Optional[HistoricalBaseline] = None
    ) -> float:
        """Compute historical baseline score (0-1, higher = better)."""
        if baseline:
            mortality_score = max(0, 1 - baseline.avg_mortality_rate / 0.05)
            return mortality_score
        if not logs:
            return 0.5
        all_mortality = []
        for log in logs:
            if log.bird_count > 0:
                all_mortality.append(log.mortality_count / log.bird_count)
        return max(0, 1 - np.mean(all_mortality) / 0.05) if all_mortality else 0.5

    def build_feature_vector(
        self,
        logs: List[FarmLog],
        baseline: Optional[HistoricalBaseline] = None,
    ) -> pd.DataFrame:
        """Build a feature DataFrame from farm logs."""
        features = {
            "feed_intake_delta": self.compute_feed_intake_delta(logs, baseline),
            "water_consumption_delta": self.compute_water_consumption_delta(logs, baseline),
            "mortality_rate": self.compute_mortality_rate(logs),
            "disinfection_compliance": self.compute_disinfection_compliance(logs),
            "visitor_frequency": self.compute_visitor_frequency(logs),
            "historical_baseline": self.compute_historical_baseline(logs, baseline),
        }
        df = pd.DataFrame([features])
        return df[self.config.features]

    def build_training_features(
        self, logs: List[FarmLog], baselines: dict
    ) -> pd.DataFrame:
        """Build feature matrix for training from multiple sheds."""
        rows = []
        shed_groups = {}
        for log in logs:
            shed_groups.setdefault(log.shed_id, []).append(log)

        for shed_id, shed_logs in shed_groups.items():
            baseline = baselines.get(shed_id)
            daily_logs = self._group_by_day(shed_logs)
            for day_logs in daily_logs.values():
                features = {
                    "feed_intake_delta": self.compute_feed_intake_delta(day_logs, baseline),
                    "water_consumption_delta": self.compute_water_consumption_delta(day_logs, baseline),
                    "mortality_rate": self.compute_mortality_rate(day_logs),
                    "disinfection_compliance": self.compute_disinfection_compliance(day_logs),
                    "visitor_frequency": self.compute_visitor_frequency(day_logs),
                    "historical_baseline": self.compute_historical_baseline(day_logs, baseline),
                }
                features["shed_id"] = shed_id
                rows.append(features)

        df = pd.DataFrame(rows)
        return df

    def _group_by_day(self, logs: List[FarmLog]) -> dict:
        """Group logs by day."""
        days = {}
        for log in logs:
            day = log.timestamp.date().isoformat()
            days.setdefault(day, []).append(log)
        return days
