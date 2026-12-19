from pydantic import BaseModel
from datetime import datetime
from typing import Any, Optional

class RiskScoreBase(BaseModel):
    shed_id: int
    score: float
    factors: dict[str, Any]
    calculated_at: datetime

class RiskScoreCreate(RiskScoreBase):
    pass

class RiskScoreRead(RiskScoreBase):
    id: int
    created_at: Optional[datetime] = None

    model_config = {"from_attributes": True}
