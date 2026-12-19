from sqlalchemy import Column, Integer, String, DateTime, ForeignKey, Boolean, Float, Text
from sqlalchemy.orm import relationship
from sqlalchemy.sql import func
from app.core.database import Base

class ShedFlock(Base):
    __tablename__ = "sheds_flocks"

    id = Column(Integer, primary_key=True, index=True)
    farm_id = Column(Integer, ForeignKey("farms.id"), nullable=False)
    zone_id = Column(Integer, ForeignKey("zones.id"), nullable=True)
    name = Column(String(255), nullable=False)
    shed_code = Column(String(50), unique=True, nullable=False)
    location = Column(String(255), nullable=True)
    latitude = Column(Float, nullable=True)
    longitude = Column(Float, nullable=True)
    flock_species = Column(String(100), nullable=True)
    initial_count = Column(Integer, default=0)
    current_count = Column(Integer, default=0)
    created_at = Column(DateTime(timezone=True), server_default=func.now())
    updated_at = Column(DateTime(timezone=True), onupdate=func.now())

    farm = relationship("Farm", back_populates="sheds")
    zone = relationship("Zone", back_populates="sheds")
    logs = relationship("Log", back_populates="shed", cascade="all, delete-orphan")
    risk_scores = relationship("RiskScore", back_populates="shed", cascade="all, delete-orphan")
    alerts = relationship("Alert", back_populates="shed", cascade="all, delete-orphan")
    animals = relationship("Animal", back_populates="shed", cascade="all, delete-orphan")
    samples = relationship("Sample", back_populates="shed", cascade="all, delete-orphan")
    lab_referrals = relationship("LabReferral", back_populates="shed", cascade="all, delete-orphan")
    escalations = relationship("Escalation", back_populates="shed", cascade="all, delete-orphan")
    vaccinations = relationship("Vaccination", back_populates="shed", cascade="all, delete-orphan")
    treatments = relationship("Treatment", back_populates="shed", cascade="all, delete-orphan")
