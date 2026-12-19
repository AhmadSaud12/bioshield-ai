from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy.orm import Session
from app.core.database import get_db
from app.core.auth import get_current_user
from app.models.farm import Farm
from app.models.shed_flock import ShedFlock
from app.models.user import User
from app.schemas.farm import ShedRead

router = APIRouter(prefix="/farms", tags=["farms"])

@router.get("/{farm_id}/sheds", response_model=list[ShedRead])
def get_farm_sheds(farm_id: int, db: Session = Depends(get_db), current_user: User = Depends(get_current_user)):
    farm = db.query(Farm).filter(Farm.id == farm_id).first()
    if not farm:
        raise HTTPException(status_code=404, detail="Farm not found")
    sheds = db.query(ShedFlock).filter(ShedFlock.farm_id == farm_id).all()
    return sheds
