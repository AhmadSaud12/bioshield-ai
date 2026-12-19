from pydantic import BaseModel
from datetime import datetime
from typing import Optional
from enum import Enum

class AnimalTypeEnum(str, Enum):
    COW = "cow"
    PIG = "pig"
    POULTRY = "poultry"

class ZoneBase(BaseModel):
    zone_name: str
    zone_code: str
    animal_type: AnimalTypeEnum
    description: Optional[str] = None

class ZoneCreate(ZoneBase):
    farm_id: int

class ZoneUpdate(BaseModel):
    zone_name: Optional[str] = None
    description: Optional[str] = None

class Zone(ZoneBase):
    id: int
    farm_id: int
    created_at: datetime
    updated_at: datetime

    class Config:
        from_attributes = True
