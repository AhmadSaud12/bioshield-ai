from pydantic import BaseModel
from datetime import datetime
from typing import Optional

class DiseaseTrendBase(BaseModel):
    disease_name: str
    region: str
    season: Optional[str] = None
    risk_level: str
    description: Optional[str] = None
    start_date: datetime
    end_date: Optional[datetime] = None

class DiseaseTrendCreate(DiseaseTrendBase):
    pass

class DiseaseTrend(DiseaseTrendBase):
    id: int
    created_at: datetime

    class Config:
        from_attributes = True
