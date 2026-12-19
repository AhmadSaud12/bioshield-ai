from pydantic import BaseModel
from datetime import datetime
from typing import Optional

class LabBase(BaseModel):
    lab_name: str
    address: Optional[str] = None
    contact_number: Optional[str] = None
    email: Optional[str] = None
    lab_type: Optional[str] = None

class LabCreate(LabBase):
    pass

class LabUpdate(BaseModel):
    lab_name: Optional[str] = None
    address: Optional[str] = None
    contact_number: Optional[str] = None
    email: Optional[str] = None
    lab_type: Optional[str] = None
    is_active: Optional[bool] = None

class Lab(LabBase):
    id: int
    is_active: bool
    created_at: datetime

    class Config:
        from_attributes = True
