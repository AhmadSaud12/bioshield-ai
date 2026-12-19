from sqlalchemy.orm import Session
from app.models.movement_event import MovementEvent
from app.models.shed_flock import ShedFlock
from app.models.farm import Farm
from datetime import datetime, timedelta

def trace_contacts(db: Session, shed_id: int, window_days: int = 7) -> dict:
    shed = db.query(ShedFlock).filter(ShedFlock.id == shed_id).first()
    if not shed:
        return {"error": "shed_not_found"}
    cutoff = datetime.utcnow() - timedelta(days=window_days)
    movements = db.query(MovementEvent).filter(MovementEvent.source_shed_id == shed_id, MovementEvent.timestamp >= cutoff).all()
    contact_shed_ids = {m.destination_shed_id for m in movements if m.destination_shed_id}
    contact_farm_ids = {m.destination_farm_id for m in movements}
    return {
        "shed_id": shed_id,
        "window_days": window_days,
        "contact_shed_count": len(contact_shed_ids),
        "contact_farm_count": len(contact_farm_ids),
        "movement_count": len(movements),
    }
