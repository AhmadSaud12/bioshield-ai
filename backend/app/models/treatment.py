from sqlalchemy import Column, Integer, String, DateTime, ForeignKey, Text, Enum
from sqlalchemy.orm import relationship
from sqlalchemy.sql import func
from app.core.database import Base
import enum

class TreatmentOutcome(str, enum.Enum):
    RECOVERED = "recovered"
    ONGOING = "ongoing"
    DECEASED = "deceased"

class Treatment(Base):
    __tablename__ = "treatments"

    id = Column(Integer, primary_key=True, index=True)
    treatment_id = Column(String(100), unique=True, nullable=False, index=True)
    animal_id = Column(Integer, ForeignKey("animals.id"), nullable=True)
    shed_id = Column(Integer, ForeignKey("sheds_flocks.id"), nullable=True)
    zone_id = Column(Integer, ForeignKey("zones.id"), nullable=False)
    diagnosis = Column(String(255), nullable=False)
    medication = Column(String(255), nullable=False)
    dosage = Column(String(100), nullable=True)
    administered_by = Column(String(255), nullable=True)
    start_date = Column(DateTime(timezone=True), nullable=False)
    end_date = Column(DateTime(timezone=True), nullable=True)
    withdrawal_period_days = Column(Integer, nullable=True)
    outcome = Column(Enum(TreatmentOutcome), nullable=True)
    notes = Column(Text, nullable=True)
    created_at = Column(DateTime(timezone=True), server_default=func.now())
    updated_at = Column(DateTime(timezone=True), onupdate=func.now())

    animal = relationship("Animal", back_populates="treatments")
    shed = relationship("ShedFlock", back_populates="treatments")
    zone = relationship("Zone", back_populates="treatments")
