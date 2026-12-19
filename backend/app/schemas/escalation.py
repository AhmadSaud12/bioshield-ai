from pydantic import BaseModel
from datetime import datetime
from typing import Optional
from enum import Enum

class UrgencyLevelEnum(str, Enum):
    ROUTINE = "routine"
    URGENT = "urgent"
    EMERGENCY = "emergency"

class EscalationStatusEnum(str, Enum):
    ESCALATED = "escalated"
    VET_REVIEWING = "vet_reviewing"
    VET_VISITED = "vet_visited"
    CASE_CLOSED = "case_closed"

class EscalationBase(BaseModel):
    escalation_id: str
    animal_id: Optional[int] = None
    shed_id: Optional[int] = None
    zone_id: int
    reported_by_id: int
    assigned_to_vet_id: Optional[int] = None
    urgency: UrgencyLevelEnum = UrgencyLevelEnum.ROUTINE
    description: str
    voice_note_path: Optional[str] = None
    photo_path: Optional[str] = None
    status: EscalationStatusEnum = EscalationStatusEnum.ESCALATED
    vet_notes: Optional[str] = None

class EscalationCreate(EscalationBase):
    pass

class EscalationUpdate(BaseModel):
    assigned_to_vet_id: Optional[int] = None
    status: Optional[EscalationStatusEnum] = None
    vet_notes: Optional[str] = None

class Escalation(EscalationBase):
    id: int
    created_at: datetime
    updated_at: datetime

    class Config:
        from_attributes = True
