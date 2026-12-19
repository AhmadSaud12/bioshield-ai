from pydantic import BaseModel
from datetime import datetime
from typing import Any, Optional

class QuarantineZoneBase(BaseModel):
    farm_id: int
    name: str
    boundary: dict[str, Any]
    radius_meters: Optional[int] = None
    start_date: datetime
    end_date: Optional[datetime] = None
    is_active: bool = True

class QuarantineZoneCreate(QuarantineZoneBase):
    pass

class QuarantineZoneRead(QuarantineZoneBase):
    id: int
    created_at: Optional[datetime] = None
    updated_at: Optional[datetime] = None

    model_config = {"from_attributes": True}
