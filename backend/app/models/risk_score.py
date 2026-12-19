from sqlalchemy import Column, Integer, String, DateTime, ForeignKey, Float, JSON
from sqlalchemy.orm import relationship
from sqlalchemy.sql import func
from app.core.database import Base

class RiskScore(Base):
    __tablename__ = "risk_scores"

    id = Column(Integer, primary_key=True, index=True)
    shed_id = Column(Integer, ForeignKey("sheds_flocks.id"), nullable=False)
    score = Column(Float, nullable=False)
    factors = Column(JSON, nullable=False)
    calculated_at = Column(DateTime(timezone=True), nullable=False)
    created_at = Column(DateTime(timezone=True), server_default=func.now())

    shed = relationship("ShedFlock", back_populates="risk_scores")
