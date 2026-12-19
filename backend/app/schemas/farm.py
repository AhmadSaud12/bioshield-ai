from pydantic import BaseModel
from datetime import datetime
from typing import Any, Optional

class FarmBase(BaseModel):
    name: str
    location: dict[str, Any]
    owner_id: int

class FarmCreate(FarmBase):
    pass

class FarmRead(FarmBase):
    id: int
    is_active: bool
    created_at: Optional[datetime] = None

    model_config = {"from_attributes": True}

class ShedBase(BaseModel):
    name: str
    farm_id: int
    capacity: int
    current_count: int = 0
    bird_type: Optional[str] = None

class ShedCreate(ShedBase):
    pass

class ShedRead(ShedBase):
    id: int
    created_at: Optional[datetime] = None

    model_config = {"from_attributes": True}
