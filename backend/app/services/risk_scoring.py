from typing import Optional
from sqlalchemy.orm import Session
from app.models.risk_score import RiskScore
from app.models.log import Log
from app.models.shed_flock import ShedFlock
from datetime import datetime, timedelta
import random

def calculate_risk_score(db: Session, shed_id: int, window_days: int = 7) -> Optional[RiskScore]:
    shed = db.query(ShedFlock).filter(ShedFlock.id == shed_id).first()
    if not shed:
        return None

    cutoff = datetime.utcnow() - timedelta(days=window_days)
    logs = db.query(Log).filter(Log.shed_id == shed_id, Log.timestamp >= cutoff).all()
    
    # Simple heuristic risk calculation (replace with ML model in production)
    score = 0.0
    factors: dict = {}
    if logs:
        mortality_events = [l for l in logs if l.log_type == "mortality"]
        feed_events = [l for l in logs if l.log_type == "feed"]
        water_events = [l for l in logs if l.log_type == "water"]
        score += min(len(mortality_events) * 10, 50)
        factors["mortality_events"] = len(mortality_events)
        if len(feed_events) < window_days:
            score += 15
            factors["feed_gaps"] = window_days - len(feed_events)
        if len(water_events) < window_days:
            score += 10
            factors["water_gaps"] = window_days - len(water_events)
    else:
        factors["no_logs"] = True
        score += 30

    # Clamp score 0-100
    score = max(0.0, min(100.0, score + random.uniform(-5, 5)))

    risk_score = RiskScore(
        shed_id=shed_id,
        score=round(score, 2),
        factors=factors,
        calculated_at=datetime.utcnow(),
    )
    db.add(risk_score)
    db.commit()
    db.refresh(risk_score)
    return risk_score
