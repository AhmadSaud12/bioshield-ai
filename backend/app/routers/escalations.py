from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from app.core.database import get_db
from app.models.escalation import Escalation as EscalationModel
from app.schemas.escalation import EscalationCreate, EscalationUpdate, Escalation
from app.core.auth import get_current_user

router = APIRouter()

@router.get("/", response_model=list[Escalation])
def get_escalations(zone_id: int = None, status: str = None, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    query = db.query(EscalationModel)
    if zone_id:
        query = query.filter(EscalationModel.zone_id == zone_id)
    if status:
        query = query.filter(EscalationModel.status == status)
    return query.all()

@router.post("/", response_model=Escalation)
def create_escalation(escalation: EscalationCreate, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    db_escalation = EscalationModel(**escalation.dict())
    db.add(db_escalation)
    db.commit()
    db.refresh(db_escalation)
    return db_escalation

@router.put("/{escalation_id}", response_model=Escalation)
def update_escalation(escalation_id: int, escalation: EscalationUpdate, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    db_escalation = db.query(EscalationModel).filter(EscalationModel.id == escalation_id).first()
    if not db_escalation:
        raise HTTPException(status_code=404, detail="Escalation not found")
    for key, value in escalation.dict(exclude_unset=True).items():
        setattr(db_escalation, key, value)
    db.commit()
    db.refresh(db_escalation)
    return db_escalation
