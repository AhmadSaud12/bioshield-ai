from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from app.core.database import get_db
from app.models.lab_referral import LabReferral as LabReferralModel
from app.schemas.lab_referral import LabReferralCreate, LabReferralUpdate, LabReferral
from app.core.auth import get_current_user

router = APIRouter()

@router.get("/", response_model=list[LabReferral])
def get_lab_referrals(zone_id: int = None, sample_id: int = None, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    query = db.query(LabReferralModel)
    if zone_id:
        query = query.filter(LabReferralModel.zone_id == zone_id)
    if sample_id:
        query = query.filter(LabReferralModel.sample_id == sample_id)
    return query.all()

@router.post("/", response_model=LabReferral)
def create_lab_referral(referral: LabReferralCreate, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    db_referral = LabReferralModel(**referral.dict())
    db.add(db_referral)
    db.commit()
    db.refresh(db_referral)
    return db_referral

@router.put("/{referral_id}", response_model=LabReferral)
def update_lab_referral(referral_id: int, referral: LabReferralUpdate, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    db_referral = db.query(LabReferralModel).filter(LabReferralModel.id == referral_id).first()
    if not db_referral:
        raise HTTPException(status_code=404, detail="Lab referral not found")
    for key, value in referral.dict(exclude_unset=True).items():
        setattr(db_referral, key, value)
    db.commit()
    db.refresh(db_referral)
    return db_referral
