from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from app.core.database import get_db
from app.models.disease_trend import DiseaseTrend as DiseaseTrendModel
from app.schemas.disease_trend import DiseaseTrendCreate, DiseaseTrend
from app.core.auth import get_current_user

router = APIRouter()

@router.get("/", response_model=list[DiseaseTrend])
def get_disease_trends(region: str = None, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    query = db.query(DiseaseTrendModel)
    if region:
        query = query.filter(DiseaseTrendModel.region == region)
    return query.all()

@router.post("/", response_model=DiseaseTrend)
def create_disease_trend(trend: DiseaseTrendCreate, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    db_trend = DiseaseTrendModel(**trend.dict())
    db.add(db_trend)
    db.commit()
    db.refresh(db_trend)
    return db_trend
