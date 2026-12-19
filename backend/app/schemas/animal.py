from pydantic import BaseModel
from datetime import datetime
from typing import Optional

class AnimalBase(BaseModel):
    animal_tag_id: str
    animal_name: Optional[str] = None
    animal_type: str
    zone_id: int
    shed_id: Optional[int] = None
    breed: Optional[str] = None
    age_months: Optional[int] = None
    weight_kg: Optional[float] = None
    status: str = "healthy"

class AnimalCreate(AnimalBase):
    pass

class AnimalUpdate(BaseModel):
    animal_name: Optional[str] = None
    status: Optional[str] = None
    weight_kg: Optional[float] = None

class Animal(AnimalBase):
    id: int
    created_at: datetime
    updated_at: datetime

    class Config:
        from_attributes = True
