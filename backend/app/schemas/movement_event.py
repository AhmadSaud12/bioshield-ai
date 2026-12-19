from pydantic import BaseModel
from datetime import datetime
from typing import Any, Optional

class MovementEventBase(BaseModel):
    source_shed_id: int
    destination_farm_id: int
    destination_shed_id: Optional[int] = None
    vehicle_registration: Optional[str] = None
    purpose: Optional[str] = None
    timestamp: datetime
    location: Optional[dict[str, Any]] = None

class MovementEventCreate(MovementEventBase):
    pass

class MovementEventRead(MovementEventBase):
    id: int
    created_at: Optional[datetime] = None

    model_config = {"from_attributes": True}
