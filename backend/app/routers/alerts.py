from typing import Optional
from fastapi import APIRouter, Depends, Query, HTTPException, status
from sqlalchemy.orm import Session
from app.core.database import get_db
from app.core.auth import get_current_user
from app.models.alert import Alert, AlertStatus
from app.models.user import User
from app.schemas.alert import AlertRead, AcknowledgeRequest

router = APIRouter(prefix="/alerts", tags=["alerts"])

@router.get("", response_model=list[AlertRead])
def get_alerts(
    vet_id: Optional[int] = Query(None),
    status: Optional[str] = Query(None),
    db: Session = Depends(get_db),
    current_user = Depends(get_current_user),
):
    query = db.query(Alert)
    if vet_id:
        query = query.filter(Alert.assigned_vet_id == vet_id)
    if status:
        try:
            query = query.filter(Alert.status == AlertStatus(status))
        except ValueError:
            raise HTTPException(status_code=400, detail="Invalid status")
    return query.all()

@router.post("/{alert_id}/acknowledge", response_model=AlertRead)
def acknowledge_alert(alert_id: int, payload: AcknowledgeRequest, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    alert = db.query(Alert).filter(Alert.id == alert_id).first()
    if not alert:
        raise HTTPException(status_code=404, detail="Alert not found")
    vet = db.query(User).filter(User.id == payload.vet_id, User.role == "vet").first()
    if not vet:
        raise HTTPException(status_code=400, detail="Invalid vet_id")
    alert.status = AlertStatus.ACKNOWLEDGED
    alert.assigned_vet_id = vet.id
    db.commit()
    db.refresh(alert)
    return alert
