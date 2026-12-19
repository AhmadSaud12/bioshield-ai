from sqlalchemy import Column, Integer, String, DateTime, ForeignKey
from sqlalchemy.orm import relationship
from sqlalchemy.sql import func
from app.core.database import Base

class MovementEvent(Base):
    __tablename__ = "movement_events"

    id = Column(Integer, primary_key=True, index=True)
    source_shed_id = Column(Integer, ForeignKey("sheds_flocks.id"), nullable=False)
    destination_farm_id = Column(Integer, ForeignKey("farms.id"), nullable=False)
    destination_shed_id = Column(Integer, ForeignKey("sheds_flocks.id"), nullable=True)
    vehicle_registration = Column(String(50))
    purpose = Column(String(255))
    timestamp = Column(DateTime(timezone=True), nullable=False)
    location = Column(String(255))
    created_at = Column(DateTime(timezone=True), server_default=func.now())
