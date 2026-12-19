from sqlalchemy import Column, Integer, String, Float, DateTime, Text
from sqlalchemy.orm import relationship
from sqlalchemy.sql import func
from app.core.database import Base

class Outbreak(Base):
    __tablename__ = "outbreaks"

    id = Column(Integer, primary_key=True, index=True)
    outbreak_id = Column(String(100), unique=True, nullable=False, index=True)
    disease_name = Column(String(255), nullable=False)
    latitude = Column(Float, nullable=False)
    longitude = Column(Float, nullable=False)
    distance_km = Column(Float, nullable=True)
    severity = Column(String(50), nullable=False)
    reported_at = Column(DateTime(timezone=True), nullable=False)
    notes = Column(Text, nullable=True)
    created_at = Column(DateTime(timezone=True), server_default=func.now())
