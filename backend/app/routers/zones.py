from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from app.core.database import get_db
from app.models.zone import Zone as ZoneModel
from app.schemas.zone import ZoneCreate, ZoneUpdate, Zone
from app.core.auth import get_current_user

router = APIRouter()

@router.get("/", response_model=list[Zone])
def get_zones(db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    return db.query(ZoneModel).filter(ZoneModel.farm_id == current_user.farm_id).all()

@router.post("/", response_model=Zone)
def create_zone(zone: ZoneCreate, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    db_zone = ZoneModel(**zone.dict())
    db.add(db_zone)
    db.commit()
    db.refresh(db_zone)
    return db_zone

@router.put("/{zone_id}", response_model=Zone)
def update_zone(zone_id: int, zone: ZoneUpdate, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    db_zone = db.query(ZoneModel).filter(ZoneModel.id == zone_id).first()
    if not db_zone:
        raise HTTPException(status_code=404, detail="Zone not found")
    for key, value in zone.dict(exclude_unset=True).items():
        setattr(db_zone, key, value)
    db.commit()
    db.refresh(db_zone)
    return db_zone

@router.delete("/{zone_id}")
def delete_zone(zone_id: int, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    db_zone = db.query(ZoneModel).filter(ZoneModel.id == zone_id).first()
    if not db_zone:
        raise HTTPException(status_code=404, detail="Zone not found")
    db.delete(db_zone)
    db.commit()
    return {"message": "Zone deleted"}
