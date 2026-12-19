from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from app.core.database import get_db
from app.models.advisory import Advisory as AdvisoryModel
from app.schemas.advisory import AdvisoryCreate, AdvisoryUpdate, Advisory
from app.core.auth import get_current_user

router = APIRouter()

@router.get("/", response_model=list[Advisory])
def get_advisories(db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    return db.query(AdvisoryModel).order_by(AdvisoryModel.created_at.desc()).all()

@router.post("/", response_model=Advisory)
def create_advisory(advisory: AdvisoryCreate, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    db_advisory = AdvisoryModel(**advisory.dict())
    db.add(db_advisory)
    db.commit()
    db.refresh(db_advisory)
    return db_advisory

@router.put("/{advisory_id}", response_model=Advisory)
def update_advisory(advisory_id: int, advisory: AdvisoryUpdate, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    db_advisory = db.query(AdvisoryModel).filter(AdvisoryModel.id == advisory_id).first()
    if not db_advisory:
        raise HTTPException(status_code=404, detail="Advisory not found")
    for key, value in advisory.dict(exclude_unset=True).items():
        setattr(db_advisory, key, value)
    db.commit()
    db.refresh(db_advisory)
    return db_advisory
