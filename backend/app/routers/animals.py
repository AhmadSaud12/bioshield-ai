from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from app.core.database import get_db
from app.models.animal import Animal as AnimalModel
from app.schemas.animal import AnimalCreate, AnimalUpdate, Animal
from app.core.auth import get_current_user

router = APIRouter()

@router.get("/", response_model=list[Animal])
def get_animals(zone_id: int = None, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    query = db.query(AnimalModel)
    if zone_id:
        query = query.filter(AnimalModel.zone_id == zone_id)
    return query.all()

@router.post("/", response_model=Animal)
def create_animal(animal: AnimalCreate, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    db_animal = AnimalModel(**animal.dict())
    db.add(db_animal)
    db.commit()
    db.refresh(db_animal)
    return db_animal

@router.put("/{animal_id}", response_model=Animal)
def update_animal(animal_id: int, animal: AnimalUpdate, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    db_animal = db.query(AnimalModel).filter(AnimalModel.id == animal_id).first()
    if not db_animal:
        raise HTTPException(status_code=404, detail="Animal not found")
    for key, value in animal.dict(exclude_unset=True).items():
        setattr(db_animal, key, value)
    db.commit()
    db.refresh(db_animal)
    return db_animal

@router.delete("/{animal_id}")
def delete_animal(animal_id: int, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    db_animal = db.query(AnimalModel).filter(AnimalModel.id == animal_id).first()
    if not db_animal:
        raise HTTPException(status_code=404, detail="Animal not found")
    db.delete(db_animal)
    db.commit()
    return {"message": "Animal deleted"}
