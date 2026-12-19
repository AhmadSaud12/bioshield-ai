from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from app.core.database import get_db
from app.models.lab import Lab as LabModel
from app.schemas.lab import LabCreate, LabUpdate, Lab
from app.core.auth import get_current_user

router = APIRouter()

@router.get("/", response_model=list[Lab])
def get_labs(db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    return db.query(LabModel).filter(LabModel.is_active == True).all()

@router.post("/", response_model=Lab)
def create_lab(lab: LabCreate, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    db_lab = LabModel(**lab.dict())
    db.add(db_lab)
    db.commit()
    db.refresh(db_lab)
    return db_lab

@router.put("/{lab_id}", response_model=Lab)
def update_lab(lab_id: int, lab: LabUpdate, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    db_lab = db.query(LabModel).filter(LabModel.id == lab_id).first()
    if not db_lab:
        raise HTTPException(status_code=404, detail="Lab not found")
    for key, value in lab.dict(exclude_unset=True).items():
        setattr(db_lab, key, value)
    db.commit()
    db.refresh(db_lab)
    return db_lab
