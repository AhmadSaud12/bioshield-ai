from pydantic import BaseModel
from datetime import datetime
from typing import Optional

class AdvisoryBase(BaseModel):
    advisory_id: str
    title: str
    message: str
    language: str = "en"
    target_roles: Optional[str] = None
    target_zone_ids: Optional[str] = None
    priority: str = "medium"
    is_read: bool = False

class AdvisoryCreate(AdvisoryBase):
    pass

class AdvisoryUpdate(BaseModel):
    is_read: Optional[bool] = None

class Advisory(AdvisoryBase):
    id: int
    created_at: datetime

    class Config:
        from_attributes = True
