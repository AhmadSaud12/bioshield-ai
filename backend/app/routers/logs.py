from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy.orm import Session
import uuid
from app.core.database import get_db
from app.core.auth import get_current_user
from app.models.user import User
from app.models.log import Log
from app.schemas.log import BatchLogsRequest, LogRead
from sqlalchemy.dialects.postgresql import insert

router = APIRouter(prefix="/logs", tags=["logs"])

@router.post("/batch", response_model=list[LogRead], status_code=status.HTTP_201_CREATED)
def batch_upload(payload: BatchLogsRequest, db: Session = Depends(get_db), current_user: User = Depends(get_current_user)):
    results = []
    for item in payload.logs:
        key = item.idempotency_key or str(uuid.uuid4())
        stmt = insert(Log).values(
            shed_id=item.shed_id,
            submitted_by=current_user.id,
            log_type=item.log_type,
            data=item.data,
            timestamp=item.timestamp,
            idempotency_key=key,
        ).on_conflict_do_nothing(constraint="uq_log_idempotency_key").returning(Log)
        log_obj = db.execute(stmt).scalar_one_or_none()
        if log_obj:
            results.append(log_obj)
    db.commit()
    if not results:
        raise HTTPException(status_code=status.HTTP_200_OK, detail="No new records inserted (all duplicates)")
    return results
