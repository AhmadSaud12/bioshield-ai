from sqlalchemy import Column, Integer, String, DateTime, ForeignKey, Boolean, Text, Float, Enum
from sqlalchemy.orm import relationship
from sqlalchemy.sql import func
from app.core.database import Base
import enum

class AnimalType(str, enum.Enum):
    COW = "cow"
    PIG = "pig"
    POULTRY = "poultry"

class Zone(Base):
    __tablename__ = "zones"

    id = Column(Integer, primary_key=True, index=True)
    farm_id = Column(Integer, ForeignKey("farms.id"), nullable=False)
    zone_name = Column(String(255), nullable=False)
    zone_code = Column(String(50), unique=True, nullable=False)
    animal_type = Column(Enum(AnimalType), nullable=False)
    description = Column(Text, nullable=True)
    created_at = Column(DateTime(timezone=True), server_default=func.now())
    updated_at = Column(DateTime(timezone=True), onupdate=func.now())

    farm = relationship("Farm", back_populates="zones")
    sheds = relationship("ShedFlock", back_populates="zone", cascade="all, delete-orphan")
    animals = relationship("Animal", back_populates="zone", cascade="all, delete-orphan")
    samples = relationship("Sample", back_populates="zone", cascade="all, delete-orphan")
    lab_referrals = relationship("LabReferral", back_populates="zone", cascade="all, delete-orphan")
    escalations = relationship("Escalation", back_populates="zone", cascade="all, delete-orphan")
    vaccinations = relationship("Vaccination", back_populates="zone", cascade="all, delete-orphan")
    treatments = relationship("Treatment", back_populates="zone", cascade="all, delete-orphan")
    weather_data = relationship("WeatherData", back_populates="zone", cascade="all, delete-orphan")
