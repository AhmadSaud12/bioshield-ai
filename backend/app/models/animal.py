import enum
from sqlalchemy import Column, Integer, String, DateTime, ForeignKey, Boolean, Float, Text
from sqlalchemy.orm import relationship
from sqlalchemy.sql import func
from app.core.database import Base

class AnimalStatus(str, enum.Enum):
    HEALTHY = "healthy"
    UNDER_OBSERVATION = "under_observation"
    ISOLATED = "isolated"

class Animal(Base):
    __tablename__ = "animals"

    id = Column(Integer, primary_key=True, index=True)
    animal_tag_id = Column(String(100), unique=True, nullable=False, index=True)
    animal_name = Column(String(255), nullable=True)
    animal_type = Column(String(50), nullable=False)
    zone_id = Column(Integer, ForeignKey("zones.id"), nullable=False)
    shed_id = Column(Integer, ForeignKey("sheds_flocks.id"), nullable=True)
    breed = Column(String(100), nullable=True)
    age_months = Column(Integer, nullable=True)
    weight_kg = Column(Float, nullable=True)
    status = Column(String(50), default=AnimalStatus.HEALTHY, nullable=False)
    created_at = Column(DateTime(timezone=True), server_default=func.now())
    updated_at = Column(DateTime(timezone=True), onupdate=func.now())

    zone = relationship("Zone", back_populates="animals")
    shed = relationship("ShedFlock", back_populates="animals")
    samples = relationship("Sample", back_populates="animal", cascade="all, delete-orphan")
    lab_referrals = relationship("LabReferral", back_populates="animal", cascade="all, delete-orphan")
    escalations = relationship("Escalation", back_populates="animal", cascade="all, delete-orphan")
    vaccinations = relationship("Vaccination", back_populates="animal", cascade="all, delete-orphan")
    treatments = relationship("Treatment", back_populates="animal", cascade="all, delete-orphan")
