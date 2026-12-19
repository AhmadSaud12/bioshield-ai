from typing import Optional
from pydantic import BaseModel
from datetime import datetime

class AlertBase(BaseModel):
    shed_id: int
    alert_type: str
    severity: str
    message: str
    status: str

class AlertCreate(AlertBase):
    pass

class AlertRead(AlertBase):
    id: int
    assigned_vet_id: Optional[int] = None
    created_at: Optional[datetime] = None
    updated_at: Optional[datetime] = None

    model_config = {"from_attributes": True}

class AcknowledgeRequest(BaseModel):
    vet_id: int
