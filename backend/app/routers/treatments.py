from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from app.core.database import get_db
from app.models.treatment import Treatment as TreatmentModel
from app.schemas.treatment import TreatmentCreate, TreatmentUpdate, Treatment
from app.core.auth import get_current_user

router = APIRouter()

@router.get("/", response_model=list[Treatment])
def get_treatments(zone_id: int = None, animal_id: int = None, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    query = db.query(TreatmentModel)
    if zone_id:
        query = query.filter(TreatmentModel.zone_id == zone_id)
    if animal_id:
        query = query.filter(TreatmentModel.animal_id == animal_id)
    return query.all()

@router.post("/", response_model=Treatment)
def create_treatment(treatment: TreatmentCreate, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    db_treatment = TreatmentModel(**treatment.dict())
    db.add(db_treatment)
    db.commit()
    db.refresh(db_treatment)
    return db_treatment

@router.put("/{treatment_id}", response_model=Treatment)
def update_treatment(treatment_id: int, treatment: TreatmentUpdate, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    db_treatment = db.query(TreatmentModel).filter(TreatmentModel.id == treatment_id).first()
    if not db_treatment:
        raise HTTPException(status_code=404, detail="Treatment not found")
    for key, value in treatment.dict(exclude_unset=True).items():
        setattr(db_treatment, key, value)
    db.commit()
    db.refresh(db_treatment)
    return db_treatment
