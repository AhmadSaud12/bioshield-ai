"""Synthetic data generators for BioShield-AI demo and testing."""

import random
import uuid
from datetime import datetime, timedelta
from typing import List, Optional, Tuple

import numpy as np

from ..models import FarmLog, MovementEvent, HistoricalBaseline


class FarmLogGenerator:
    """Generates synthetic farm log data."""

    def __init__(self, seed: Optional[int] = 42):
        self.rng = np.random.default_rng(seed)
        self.py_rng = random.Random(seed)

    def generate_logs(
        self,
        shed_id: str,
        num_days: int = 30,
        logs_per_day: int = 4,
        base_feed_intake: float = 500.0,
        base_water_consumption: float = 800.0,
        base_bird_count: int = 10000,
        anomaly_days: Optional[List[int]] = None,
    ) -> List[FarmLog]:
        """Generate synthetic farm logs for a shed."""
        logs = []
        start_date = datetime.now() - timedelta(days=num_days)
        anomaly_days = anomaly_days or []

        for day in range(num_days):
            current_date = start_date + timedelta(days=day)
            is_anomaly = day in anomaly_days

            for log_idx in range(logs_per_day):
                timestamp = current_date + timedelta(hours=6 * log_idx)

                if is_anomaly:
                    feed_intake = base_feed_intake * self.rng.uniform(0.5, 0.75)
                    water_consumption = base_water_consumption * self.rng.uniform(0.6, 0.8)
                    mortality_count = int(self.rng.uniform(50, 150))
                    disinfection_done = self.py_rng.random() < 0.3
                    visitor_count = int(self.rng.uniform(8, 15))
                else:
                    feed_intake = base_feed_intake * self.rng.uniform(0.9, 1.1)
                    water_consumption = base_water_consumption * self.rng.uniform(0.9, 1.1)
                    mortality_count = int(self.rng.uniform(5, 25))
                    disinfection_done = self.py_rng.random() < 0.9
                    visitor_count = int(self.rng.uniform(1, 5))

                bird_count = base_bird_count - mortality_count * day
                bird_count = max(bird_count, 1000)

                logs.append(FarmLog(
                    shed_id=shed_id,
                    timestamp=timestamp,
                    feed_intake=round(feed_intake, 2),
                    water_consumption=round(water_consumption, 2),
                    mortality_count=mortality_count,
                    bird_count=bird_count,
                    disinfection_done=disinfection_done,
                    visitor_count=visitor_count,
                    carcass_disposed=self.py_rng.random() < 0.85,
                ))

        return logs

    def generate_multi_shed_logs(
        self,
        shed_ids: List[str],
        num_days: int = 30,
        anomaly_sheds: Optional[List[str]] = None,
    ) -> List[FarmLog]:
        """Generate logs for multiple sheds."""
        all_logs = []
        anomaly_sheds = anomaly_sheds or []

        for shed_id in shed_ids:
            anomaly_days = list(range(num_days - 5, num_days)) if shed_id in anomaly_sheds else []
            logs = self.generate_logs(
                shed_id=shed_id,
                num_days=num_days,
                anomaly_days=anomaly_days,
            )
            all_logs.extend(logs)

        return all_logs


class MovementEventGenerator:
    """Generates synthetic movement events for contact tracing."""

    def __init__(self, seed: Optional[int] = 42):
        self.rng = np.random.default_rng(seed)
        self.py_rng = random.Random(seed)

    def generate_events(
        self,
        num_sheds: int = 5,
        num_workers: int = 10,
        num_equipment: int = 8,
        num_days: int = 7,
        events_per_day: int = 20,
    ) -> List[MovementEvent]:
        """Generate synthetic movement events."""
        events = []
        start_date = datetime.now() - timedelta(days=num_days)

        shed_ids = [f"SHED_{i:03d}" for i in range(num_sheds)]
        worker_ids = [f"WORKER_{i:03d}" for i in range(num_workers)]
        equipment_ids = [f"EQ_{i:03d}" for i in range(num_equipment)]

        for day in range(num_days):
            current_date = start_date + timedelta(days=day)

            for _ in range(events_per_day):
                timestamp = current_date + timedelta(
                    hours=int(self.rng.uniform(6, 18)),
                    minutes=int(self.rng.uniform(0, 60)),
                )

                event_type = self.py_rng.choice([
                    "worker_to_shed",
                    "shed_to_worker",
                    "equipment_to_shed",
                    "shed_to_shed",
                    "worker_to_equipment",
                ])

                if event_type == "worker_to_shed":
                    src_type, src_id = "worker", self.py_rng.choice(worker_ids)
                    dst_type, dst_id = "shed", self.py_rng.choice(shed_ids)
                elif event_type == "shed_to_worker":
                    src_type, src_id = "shed", self.py_rng.choice(shed_ids)
                    dst_type, dst_id = "worker", self.py_rng.choice(worker_ids)
                elif event_type == "equipment_to_shed":
                    src_type, src_id = "equipment", self.py_rng.choice(equipment_ids)
                    dst_type, dst_id = "shed", self.py_rng.choice(shed_ids)
                elif event_type == "shed_to_shed":
                    src_type, src_id = "shed", self.py_rng.choice(shed_ids)
                    dst_type, dst_id = "shed", self.py_rng.choice(shed_ids)
                    while dst_id == src_id:
                        dst_id = self.py_rng.choice(shed_ids)
                else:
                    src_type, src_id = "worker", self.py_rng.choice(worker_ids)
                    dst_type, dst_id = "equipment", self.py_rng.choice(equipment_ids)

                events.append(MovementEvent(
                    event_id=str(uuid.uuid4())[:8],
                    source_type=src_type,
                    source_id=src_id,
                    destination_type=dst_type,
                    destination_id=dst_id,
                    timestamp=timestamp,
                    duration_minutes=int(self.rng.uniform(5, 120)),
                ))

        return sorted(events, key=lambda e: e.timestamp)


class BaselineGenerator:
    """Generates synthetic historical baselines."""

    def __init__(self, seed: Optional[int] = 42):
        self.rng = np.random.default_rng(seed)

    def generate_baseline(
        self,
        shed_id: str,
        avg_feed_intake: float = 500.0,
        avg_water_consumption: float = 800.0,
        avg_mortality_rate: float = 0.01,
        avg_visitor_count: float = 3.0,
        sample_size: int = 90,
    ) -> HistoricalBaseline:
        """Generate a historical baseline for a shed."""
        end_date = datetime.now()
        start_date = end_date - timedelta(days=sample_size)

        return HistoricalBaseline(
            shed_id=shed_id,
            avg_feed_intake=avg_feed_intake * self.rng.uniform(0.95, 1.05),
            avg_water_consumption=avg_water_consumption * self.rng.uniform(0.95, 1.05),
            avg_mortality_rate=avg_mortality_rate * self.rng.uniform(0.8, 1.2),
            avg_visitor_count=avg_visitor_count * self.rng.uniform(0.8, 1.2),
            sample_size=sample_size,
            period_start=start_date,
            period_end=end_date,
        )

    def generate_baselines(self, shed_ids: List[str]) -> dict:
        """Generate baselines for multiple sheds."""
        return {sid: self.generate_baseline(sid) for sid in shed_ids}


class TrainingDataGenerator:
    """Generates complete training datasets with labels."""

    def __init__(self, seed: Optional[int] = 42):
        self.farm_gen = FarmLogGenerator(seed)
        self.baseline_gen = BaselineGenerator(seed)
        self.rng = np.random.default_rng(seed)

    def generate_training_set(
        self,
        num_sheds: int = 10,
        num_days: int = 30,
    ) -> Tuple[List[FarmLog], np.ndarray, dict]:
        """
        Generate a complete training set with risk score labels.

        Returns:
            Tuple of (logs, target_scores, baselines)
        """
        shed_ids = [f"SHED_{i:03d}" for i in range(num_sheds)]
        anomaly_sheds = shed_ids[:num_sheds // 3]

        logs = self.farm_gen.generate_multi_shed_logs(
            shed_ids=shed_ids,
            num_days=num_days,
            anomaly_sheds=anomaly_sheds,
        )

        baselines = self.baseline_gen.generate_baselines(shed_ids)

        targets = []
        for log in logs:
            if log.shed_id in anomaly_sheds:
                target = self.rng.uniform(60, 100)
            elif log.mortality_count > 30:
                target = self.rng.uniform(40, 70)
            elif not log.disinfection_done:
                target = self.rng.uniform(20, 50)
            else:
                target = self.rng.uniform(0, 25)
            targets.append(target)

        return logs, np.array(targets), baselines
