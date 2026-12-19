from sqlalchemy import Column, Integer, String, DateTime, ForeignKey, Text, Enum
from sqlalchemy.orm import relationship
from sqlalchemy.sql import func
from app.core.database import Base
import enum

class ReferralStatus(str, enum.Enum):
    PENDING = "pending"
    SENT = "sent"
    RECEIVED = "received"
    RESULTS_PENDING = "results_pending"
    RESULTS_RECEIVED = "results_received"

class LabReferral(Base):
    __tablename__ = "lab_referrals"

    id = Column(Integer, primary_key=True, index=True)
    referral_id = Column(String(100), unique=True, nullable=False, index=True)
    sample_id = Column(Integer, ForeignKey("samples.id"), nullable=False)
    animal_id = Column(Integer, ForeignKey("animals.id"), nullable=True)
    shed_id = Column(Integer, ForeignKey("sheds_flocks.id"), nullable=True)
    zone_id = Column(Integer, ForeignKey("zones.id"), nullable=False)
    lab_id = Column(Integer, ForeignKey("labs.id"), nullable=False)
    referred_by_id = Column(Integer, ForeignKey("users.id"), nullable=False)
    referred_to_id = Column(Integer, ForeignKey("users.id"), nullable=True)
    referral_date_time = Column(DateTime(timezone=True), nullable=False)
    status = Column(Enum(ReferralStatus), default=ReferralStatus.PENDING, nullable=False)
    results = Column(Text, nullable=True)
    notes = Column(Text, nullable=True)
    created_at = Column(DateTime(timezone=True), server_default=func.now())
    updated_at = Column(DateTime(timezone=True), onupdate=func.now())

    sample = relationship("Sample", back_populates="lab_referrals")
    animal = relationship("Animal", back_populates="lab_referrals")
    shed = relationship("ShedFlock", back_populates="lab_referrals")
    zone = relationship("Zone", back_populates="lab_referrals")
    lab = relationship("Lab", back_populates="lab_referrals")
    referred_by = relationship("User", foreign_keys=[referred_by_id], back_populates="referrals_sent")
    referred_to = relationship("User", foreign_keys=[referred_to_id], back_populates="referrals_received")
