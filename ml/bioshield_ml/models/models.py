"""Data models for BioShield-AI ML services."""

from dataclasses import dataclass, field
from datetime import datetime
from typing import Dict, List, Optional
from enum import Enum


class RiskLevel(Enum):
    LOW = "low"
    MEDIUM = "medium"
    HIGH = "high"
    CRITICAL = "critical"


@dataclass
class FarmLog:
    """Single farm log entry."""
    shed_id: str
    timestamp: datetime
    feed_intake: float
    water_consumption: float
    mortality_count: int
    bird_count: int
    disinfection_done: bool
    visitor_count: int
    carcass_disposed: bool


@dataclass
class MovementEvent:
    """Movement event for contact tracing."""
    event_id: str
    source_type: str  # 'shed', 'worker', 'equipment'
    source_id: str
    destination_type: str
    destination_id: str
    timestamp: datetime
    duration_minutes: int = 0


@dataclass
class RiskScore:
    """Risk score result."""
    shed_id: str
    date: str
    score: float
    risk_level: RiskLevel
    contributing_factors: List[Dict[str, float]]
    rule_violations: List[str]


@dataclass
class ExposureResult:
    """Contact tracing exposure result."""
    entity_type: str
    entity_id: str
    exposure_score: float
    hop_distance: int
    path: List[str]
    exposure_time: Optional[datetime] = None


@dataclass
class HistoricalBaseline:
    """Historical baseline metrics for a shed."""
    shed_id: str
    avg_feed_intake: float
    avg_water_consumption: float
    avg_mortality_rate: float
    avg_visitor_count: float
    sample_size: int
    period_start: datetime
    period_end: datetime
