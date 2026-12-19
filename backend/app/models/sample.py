from sqlalchemy import Column, Integer, String, DateTime, ForeignKey, Text, Enum
from sqlalchemy.orm import relationship
from sqlalchemy.sql import func
from app.core.database import Base
import enum

class SampleType(str, enum.Enum):
    BLOOD = "blood"
    SWAB = "swab"
    TISSUE = "tissue"
    FECAL = "fecal"
    FEED_WATER = "feed_water"
    OTHER = "other"

class Sample(Base):
    __tablename__ = "samples"

    id = Column(Integer, primary_key=True, index=True)
    sample_id = Column(String(100), unique=True, nullable=False, index=True)
    sample_type = Column(Enum(SampleType), nullable=False)
    animal_id = Column(Integer, ForeignKey("animals.id"), nullable=True)
    shed_id = Column(Integer, ForeignKey("sheds_flocks.id"), nullable=True)
    zone_id = Column(Integer, ForeignKey("zones.id"), nullable=False)
    collected_by_id = Column(Integer, ForeignKey("users.id"), nullable=False)
    collection_date_time = Column(DateTime(timezone=True), nullable=False)
    reason = Column(String(255), nullable=True)
    photo_path = Column(String(255), nullable=True)
    notes = Column(Text, nullable=True)
    created_at = Column(DateTime(timezone=True), server_default=func.now())
    updated_at = Column(DateTime(timezone=True), onupdate=func.now())

    animal = relationship("Animal", back_populates="samples")
    shed = relationship("ShedFlock", back_populates="samples")
    zone = relationship("Zone", back_populates="samples")
    collected_by = relationship("User", back_populates="samples")
    lab_referrals = relationship("LabReferral", back_populates="sample", cascade="all, delete-orphan")
