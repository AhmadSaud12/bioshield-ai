from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from app.core.database import get_db
from app.models.sample import Sample as SampleModel
from app.schemas.sample import SampleCreate, SampleUpdate, Sample
from app.core.auth import get_current_user

router = APIRouter()

@router.get("/", response_model=list[Sample])
def get_samples(zone_id: int = None, animal_id: int = None, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    query = db.query(SampleModel)
    if zone_id:
        query = query.filter(SampleModel.zone_id == zone_id)
    if animal_id:
        query = query.filter(SampleModel.animal_id == animal_id)
    return query.all()

@router.post("/", response_model=Sample)
def create_sample(sample: SampleCreate, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    db_sample = SampleModel(**sample.dict())
    db.add(db_sample)
    db.commit()
    db.refresh(db_sample)
    return db_sample

@router.put("/{sample_id}", response_model=Sample)
def update_sample(sample_id: int, sample: SampleUpdate, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    db_sample = db.query(SampleModel).filter(SampleModel.id == sample_id).first()
    if not db_sample:
        raise HTTPException(status_code=404, detail="Sample not found")
    for key, value in sample.dict(exclude_unset=True).items():
        setattr(db_sample, key, value)
    db.commit()
    db.refresh(db_sample)
    return db_sample
