from typing import Optional
from fastapi import APIRouter, Depends, Query, HTTPException
from sqlalchemy.orm import Session
from datetime import datetime
from app.core.database import get_db
from app.core.auth import get_current_user
from app.models.risk_score import RiskScore
from app.schemas.risk_score import RiskScoreRead

router = APIRouter(prefix="/risk-scores", tags=["risk-scores"])

@router.get("", response_model=list[RiskScoreRead])
def get_risk_scores(
    shed_id: Optional[int] = Query(None),
    date_range: Optional[str] = Query(None),
    db: Session = Depends(get_db),
    current_user = Depends(get_current_user),
):
    query = db.query(RiskScore)
    if shed_id:
        query = query.filter(RiskScore.shed_id == shed_id)
    if date_range:
        try:
            start_str, end_str = date_range.split(",")
            start = datetime.fromisoformat(start_str)
            end = datetime.fromisoformat(end_str)
            query = query.filter(RiskScore.calculated_at >= start, RiskScore.calculated_at <= end)
        except ValueError:
            raise HTTPException(status_code=400, detail="Invalid date_range format. Use ISO format: start,end")
    return query.all()
