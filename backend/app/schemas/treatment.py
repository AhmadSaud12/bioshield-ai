from pydantic import BaseModel
from datetime import datetime
from typing import Optional
from enum import Enum

class TreatmentOutcomeEnum(str, Enum):
    RECOVERED = "recovered"
    ONGOING = "ongoing"
    DECEASED = "deceased"

class TreatmentBase(BaseModel):
    treatment_id: str
    animal_id: Optional[int] = None
    shed_id: Optional[int] = None
    zone_id: int
    diagnosis: str
    medication: str
    dosage: Optional[str] = None
    administered_by: Optional[str] = None
    start_date: datetime
    end_date: Optional[datetime] = None
    withdrawal_period_days: Optional[int] = None
    outcome: Optional[TreatmentOutcomeEnum] = None
    notes: Optional[str] = None

class TreatmentCreate(TreatmentBase):
    pass

class TreatmentUpdate(BaseModel):
    outcome: Optional[TreatmentOutcomeEnum] = None
    notes: Optional[str] = None
    end_date: Optional[datetime] = None

class Treatment(TreatmentBase):
    id: int
    created_at: datetime
    updated_at: datetime

    class Config:
        from_attributes = True
