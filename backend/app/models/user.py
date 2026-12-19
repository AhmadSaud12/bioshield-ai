import enum
from sqlalchemy import Column, Integer, String, Enum, DateTime, Boolean, ForeignKey, Float, Text, JSON
from sqlalchemy.orm import relationship
from sqlalchemy.sql import func
from app.core.database import Base

class UserRole(str, enum.Enum):
    WORKER = "worker"
    OWNER = "owner"
    VET = "vet"
    GOV_AUTHORITY = "gov_authority"

class User(Base):
    __tablename__ = "users"

    id = Column(Integer, primary_key=True, index=True)
    email = Column(String(255), unique=True, index=True, nullable=False)
    hashed_password = Column(String(255), nullable=False)
    full_name = Column(String(255))
    role = Column(Enum(UserRole), default=UserRole.WORKER, nullable=False)
    is_active = Column(Boolean, default=True)
    created_at = Column(DateTime(timezone=True), server_default=func.now())
    updated_at = Column(DateTime(timezone=True), onupdate=func.now())

    farms = relationship("Farm", back_populates="owner")
    alerts = relationship("Alert", back_populates="assigned_vet", foreign_keys="Alert.assigned_vet_id")
    samples = relationship("Sample", back_populates="collected_by")
    referrals_sent = relationship("LabReferral", back_populates="referred_by", foreign_keys="LabReferral.referred_by_id")
    referrals_received = relationship("LabReferral", back_populates="referred_to", foreign_keys="LabReferral.referred_to_id")
    escalations_reported = relationship("Escalation", back_populates="reported_by", foreign_keys="Escalation.reported_by_id")
    escalations_assigned = relationship("Escalation", back_populates="assigned_to_vet", foreign_keys="Escalation.assigned_to_vet_id")
