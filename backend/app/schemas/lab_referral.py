from pydantic import BaseModel
from datetime import datetime
from typing import Optional
from enum import Enum

class ReferralStatusEnum(str, Enum):
    PENDING = "pending"
    SENT = "sent"
    RECEIVED = "received"
    RESULTS_PENDING = "results_pending"
    RESULTS_RECEIVED = "results_received"

class LabReferralBase(BaseModel):
    referral_id: str
    sample_id: int
    animal_id: Optional[int] = None
    shed_id: Optional[int] = None
    zone_id: int
    lab_id: int
    referred_by_id: int
    referred_to_id: Optional[int] = None
    referral_date_time: datetime
    status: ReferralStatusEnum = ReferralStatusEnum.PENDING
    results: Optional[str] = None
    notes: Optional[str] = None

class LabReferralCreate(LabReferralBase):
    pass

class LabReferralUpdate(BaseModel):
    status: Optional[ReferralStatusEnum] = None
    results: Optional[str] = None
    notes: Optional[str] = None
    referred_to_id: Optional[int] = None

class LabReferral(LabReferralBase):
    id: int
    created_at: datetime
    updated_at: datetime

    class Config:
        from_attributes = True
