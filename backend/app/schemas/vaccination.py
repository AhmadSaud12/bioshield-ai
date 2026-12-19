from pydantic import BaseModel
from datetime import datetime
from typing import Optional

class VaccinationBase(BaseModel):
    vaccination_id: str
    animal_id: Optional[int] = None
    shed_id: Optional[int] = None
    zone_id: int
    vaccine_name: str
    batch_number: Optional[str] = None
    administered_by: Optional[str] = None
    administration_date: datetime
    next_due_date: Optional[datetime] = None
    notes: Optional[str] = None

class VaccinationCreate(VaccinationBase):
    pass

class VaccinationUpdate(BaseModel):
    notes: Optional[str] = None
    next_due_date: Optional[datetime] = None

class Vaccination(VaccinationBase):
    id: int
    created_at: datetime
    updated_at: datetime

    class Config:
        from_attributes = True
