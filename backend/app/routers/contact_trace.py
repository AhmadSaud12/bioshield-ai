from fastapi import APIRouter, Depends, Query, HTTPException
from sqlalchemy.orm import Session
from datetime import datetime, timedelta
from app.core.database import get_db
from app.core.auth import get_current_user
from app.models.movement_event import MovementEvent
from app.models.log import Log
from app.models.risk_score import RiskScore
from app.models.shed_flock import ShedFlock
from app.models.farm import Farm
from app.schemas.movement_event import MovementEventRead
from app.schemas.log import LogRead
from app.schemas.risk_score import RiskScoreRead

router = APIRouter(prefix="/contact-trace", tags=["contact-trace"])

@router.get("/{shed_id}", response_model=dict)
def contact_trace(
    shed_id: int,
    window: str = Query("7d"),
    db: Session = Depends(get_db),
    current_user = Depends(get_current_user),
):
    shed = db.query(ShedFlock).filter(ShedFlock.id == shed_id).first()
    if not shed:
        raise HTTPException(status_code=404, detail="Shed not found")

    if window.endswith("d"):
        days = int(window[:-1])
    elif window.endswith("h"):
        days = int(window[:-1]) / 24
    else:
        days = 7
    cutoff = datetime.utcnow() - timedelta(days=days)

    movements = db.query(MovementEvent).filter(MovementEvent.source_shed_id == shed_id, MovementEvent.timestamp >= cutoff).all()
    related_logs = db.query(Log).filter(Log.shed_id == shed_id, Log.timestamp >= cutoff).all()
    risk_scores = db.query(RiskScore).filter(RiskScore.shed_id == shed_id, RiskScore.calculated_at >= cutoff).all()

    # Find contact sheds via movement events
    contact_shed_ids = {m.destination_shed_id for m in movements if m.destination_shed_id}
    contact_sheds = db.query(ShedFlock).filter(ShedFlock.id.in_(contact_shed_ids)).all() if contact_shed_ids else []
    contact_farm_ids = {m.destination_farm_id for m in movements}
    contact_farms = db.query(Farm).filter(Farm.id.in_(contact_farm_ids)).all() if contact_farm_ids else []

    return {
        "shed_id": shed_id,
        "window_days": days,
        "movements": [MovementEventRead.model_validate(m) for m in movements],
        "logs": [LogRead.model_validate(l) for l in related_logs],
        "risk_scores": [RiskScoreRead.model_validate(r) for r in risk_scores],
        "contact_sheds": [{"id": s.id, "name": s.name, "farm_id": s.farm_id} for s in contact_sheds],
        "contact_farms": [{"id": f.id, "name": f.name} for f in contact_farms],
    }
