from pydantic import BaseModel
from datetime import datetime
from typing import Any, Optional

class LogBase(BaseModel):
    shed_id: int
    log_type: str
    data: dict[str, Any]
    timestamp: datetime
    idempotency_key: Optional[str] = None

class LogCreate(LogBase):
    pass

class LogRead(LogBase):
    id: int
    submitted_by: int
    created_at: Optional[datetime] = None

    model_config = {"from_attributes": True}

class BatchLogsRequest(BaseModel):
    logs: list[LogCreate]
