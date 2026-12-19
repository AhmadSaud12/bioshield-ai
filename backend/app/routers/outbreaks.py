from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from app.core.database import get_db
from app.models.outbreak import Outbreak as OutbreakModel
from app.schemas.outbreak import OutbreakCreate, Outbreak
from app.core.auth import get_current_user

router = APIRouter()

@router.get("/", response_model=list[Outbreak])
def get_outbreaks(db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    return db.query(OutbreakModel).order_by(OutbreakModel.reported_at.desc()).all()

@router.post("/", response_model=Outbreak)
def create_outbreak(outbreak: OutbreakCreate, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    db_outbreak = OutbreakModel(**outbreak.dict())
    db.add(db_outbreak)
    db.commit()
    db.refresh(db_outbreak)
    return db_outbreak
