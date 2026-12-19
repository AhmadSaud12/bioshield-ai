from sqlalchemy import Column, Integer, String, DateTime, ForeignKey, Text
from sqlalchemy.orm import relationship
from sqlalchemy.sql import func
from app.core.database import Base

class Vaccination(Base):
    __tablename__ = "vaccinations"

    id = Column(Integer, primary_key=True, index=True)
    vaccination_id = Column(String(100), unique=True, nullable=False, index=True)
    animal_id = Column(Integer, ForeignKey("animals.id"), nullable=True)
    shed_id = Column(Integer, ForeignKey("sheds_flocks.id"), nullable=True)
    zone_id = Column(Integer, ForeignKey("zones.id"), nullable=False)
    vaccine_name = Column(String(255), nullable=False)
    batch_number = Column(String(100), nullable=True)
    administered_by = Column(String(255), nullable=True)
    administration_date = Column(DateTime(timezone=True), nullable=False)
    next_due_date = Column(DateTime(timezone=True), nullable=True)
    notes = Column(Text, nullable=True)
    created_at = Column(DateTime(timezone=True), server_default=func.now())
    updated_at = Column(DateTime(timezone=True), onupdate=func.now())

    animal = relationship("Animal", back_populates="vaccinations")
    shed = relationship("ShedFlock", back_populates="vaccinations")
    zone = relationship("Zone", back_populates="vaccinations")
