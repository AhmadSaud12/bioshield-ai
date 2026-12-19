from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from app.core.database import get_db
from app.models.vet_center import VetCenter as VetCenterModel
from app.schemas.vet_center import VetCenterCreate, VetCenterUpdate, VetCenter
from app.core.auth import get_current_user

router = APIRouter()

@router.get("/", response_model=list[VetCenter])
def get_vet_centers(db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    return db.query(VetCenterModel).filter(VetCenterModel.is_active == True).all()

@router.post("/", response_model=VetCenter)
def create_vet_center(vet_center: VetCenterCreate, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    db_vet_center = VetCenterModel(**vet_center.dict())
    db.add(db_vet_center)
    db.commit()
    db.refresh(db_vet_center)
    return db_vet_center

@router.put("/{vet_center_id}", response_model=VetCenter)
def update_vet_center(vet_center_id: int, vet_center: VetCenterUpdate, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    db_vet_center = db.query(VetCenterModel).filter(VetCenterModel.id == vet_center_id).first()
    if not db_vet_center:
        raise HTTPException(status_code=404, detail="Vet center not found")
    for key, value in vet_center.dict(exclude_unset=True).items():
        setattr(db_vet_center, key, value)
    db.commit()
    db.refresh(db_vet_center)
    return db_vet_center
