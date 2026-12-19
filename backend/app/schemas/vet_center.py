from pydantic import BaseModel
from datetime import datetime
from typing import Optional

class VetCenterBase(BaseModel):
    name: str
    address: Optional[str] = None
    latitude: float
    longitude: float
    contact_number: Optional[str] = None
    email: Optional[str] = None
    center_type: Optional[str] = None
    is_active: bool = True

class VetCenterCreate(VetCenterBase):
    pass

class VetCenterUpdate(BaseModel):
    name: Optional[str] = None
    address: Optional[str] = None
    contact_number: Optional[str] = None
    email: Optional[str] = None
    center_type: Optional[str] = None
    is_active: Optional[bool] = None

class VetCenter(VetCenterBase):
    id: int
    created_at: datetime

    class Config:
        from_attributes = True
