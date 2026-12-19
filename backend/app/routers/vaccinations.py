from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from app.core.database import get_db
from app.models.vaccination import Vaccination as VaccinationModel
from app.schemas.vaccination import VaccinationCreate, VaccinationUpdate, Vaccination
from app.core.auth import get_current_user

router = APIRouter()

@router.get("/", response_model=list[Vaccination])
def get_vaccinations(zone_id: int = None, animal_id: int = None, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    query = db.query(VaccinationModel)
    if zone_id:
        query = query.filter(VaccinationModel.zone_id == zone_id)
    if animal_id:
        query = query.filter(VaccinationModel.animal_id == animal_id)
    return query.all()

@router.post("/", response_model=Vaccination)
def create_vaccination(vaccination: VaccinationCreate, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    db_vaccination = VaccinationModel(**vaccination.dict())
    db.add(db_vaccination)
    db.commit()
    db.refresh(db_vaccination)
    return db_vaccination

@router.put("/{vaccination_id}", response_model=Vaccination)
def update_vaccination(vaccination_id: int, vaccination: VaccinationUpdate, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    db_vaccination = db.query(VaccinationModel).filter(VaccinationModel.id == vaccination_id).first()
    if not db_vaccination:
        raise HTTPException(status_code=404, detail="Vaccination not found")
    for key, value in vaccination.dict(exclude_unset=True).items():
        setattr(db_vaccination, key, value)
    db.commit()
    db.refresh(db_vaccination)
    return db_vaccination
