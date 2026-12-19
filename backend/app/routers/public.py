from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy.orm import Session
from app.core.database import get_db
from app.models.movement_event import MovementEvent
from app.schemas.movement_event import MovementEventRead

router = APIRouter(prefix="/public", tags=["public"])

@router.get("/farm-to-fork/{batch_qr_code}", response_model=list[MovementEventRead])
def get_farm_to_fork(batch_qr_code: str, db: Session = Depends(get_db)):
    # In a real implementation, batch_qr_code would be associated with a shed/batch
    # Here we mock by returning movement events from sheds with matching QR in purpose field
    events = db.query(MovementEvent).filter(MovementEvent.purpose == batch_qr_code).all()
    if not events:
        raise HTTPException(status_code=404, detail="Batch not found")
    return events
