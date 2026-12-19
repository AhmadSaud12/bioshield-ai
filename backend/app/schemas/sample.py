from pydantic import BaseModel
from datetime import datetime
from typing import Optional
from enum import Enum

class SampleTypeEnum(str, Enum):
    BLOOD = "blood"
    SWAB = "swab"
    TISSUE = "tissue"
    FECAL = "fecal"
    FEED_WATER = "feed_water"
    OTHER = "other"

class SampleBase(BaseModel):
    sample_id: str
    sample_type: SampleTypeEnum
    animal_id: Optional[int] = None
    shed_id: Optional[int] = None
    zone_id: int
    collected_by_id: int
    collection_date_time: datetime
    reason: Optional[str] = None
    photo_path: Optional[str] = None
    notes: Optional[str] = None

class SampleCreate(SampleBase):
    pass

class SampleUpdate(BaseModel):
    notes: Optional[str] = None
    photo_path: Optional[str] = None

class Sample(SampleBase):
    id: int
    created_at: datetime
    updated_at: datetime

    class Config:
        from_attributes = True
