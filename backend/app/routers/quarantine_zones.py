from typing import Optional
from fastapi import APIRouter, Depends, Query, HTTPException, status
from sqlalchemy.orm import Session
from app.core.database import get_db
from app.core.auth import get_current_user
from app.models.quarantine_zone import QuarantineZone
from app.schemas.quarantine_zone import QuarantineZoneRead

router = APIRouter(prefix="/quarantine-zones", tags=["quarantine-zones"])

@router.get("", response_model=list[QuarantineZoneRead])
def get_quarantine_zones(
    farm_id: Optional[int] = Query(None),
    db: Session = Depends(get_db),
    current_user = Depends(get_current_user),
):
    query = db.query(QuarantineZone)
    if farm_id:
        query = query.filter(QuarantineZone.farm_id == farm_id)
    return query.all()
