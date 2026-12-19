from pydantic import BaseModel
from datetime import datetime
from typing import Optional

class OutbreakBase(BaseModel):
    outbreak_id: str
    disease_name: str
    latitude: float
    longitude: float
    distance_km: Optional[float] = None
    severity: str
    reported_at: datetime
    notes: Optional[str] = None

class OutbreakCreate(OutbreakBase):
    pass

class Outbreak(OutbreakBase):
    id: int
    created_at: datetime

    class Config:
        from_attributes = True
