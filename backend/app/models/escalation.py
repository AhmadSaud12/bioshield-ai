from sqlalchemy import Column, Integer, String, DateTime, ForeignKey, Text, Enum, Float
from sqlalchemy.orm import relationship
from sqlalchemy.sql import func
from app.core.database import Base
import enum

class UrgencyLevel(str, enum.Enum):
    ROUTINE = "routine"
    URGENT = "urgent"
    EMERGENCY = "emergency"

class EscalationStatus(str, enum.Enum):
    ESCALATED = "escalated"
    VET_REVIEWING = "vet_reviewing"
    VET_VISITED = "vet_visited"
    CASE_CLOSED = "case_closed"

class Escalation(Base):
    __tablename__ = "escalations"

    id = Column(Integer, primary_key=True, index=True)
    escalation_id = Column(String(100), unique=True, nullable=False, index=True)
    animal_id = Column(Integer, ForeignKey("animals.id"), nullable=True)
    shed_id = Column(Integer, ForeignKey("sheds_flocks.id"), nullable=True)
    zone_id = Column(Integer, ForeignKey("zones.id"), nullable=False)
    reported_by_id = Column(Integer, ForeignKey("users.id"), nullable=False)
    assigned_to_vet_id = Column(Integer, ForeignKey("users.id"), nullable=True)
    urgency = Column(Enum(UrgencyLevel), default=UrgencyLevel.ROUTINE, nullable=False)
    description = Column(Text, nullable=False)
    voice_note_path = Column(String(255), nullable=True)
    photo_path = Column(String(255), nullable=True)
    status = Column(Enum(EscalationStatus), default=EscalationStatus.ESCALATED, nullable=False)
    vet_notes = Column(Text, nullable=True)
    created_at = Column(DateTime(timezone=True), server_default=func.now())
    updated_at = Column(DateTime(timezone=True), onupdate=func.now())

    animal = relationship("Animal", back_populates="escalations")
    shed = relationship("ShedFlock", back_populates="escalations")
    zone = relationship("Zone", back_populates="escalations")
    reported_by = relationship("User", foreign_keys=[reported_by_id], back_populates="escalations_reported")
    assigned_to_vet = relationship("User", foreign_keys=[assigned_to_vet_id], back_populates="escalations_assigned")
