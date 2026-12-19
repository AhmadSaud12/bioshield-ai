from pydantic import BaseModel
from datetime import datetime
from typing import Optional

class WeatherDataBase(BaseModel):
    zone_id: int
    temperature: Optional[float] = None
    humidity: Optional[float] = None
    rainfall: Optional[float] = None
    wind_speed: Optional[float] = None
    wind_direction: Optional[str] = None
    recorded_at: datetime

class WeatherDataCreate(WeatherDataBase):
    pass

class WeatherData(WeatherDataBase):
    id: int
    created_at: datetime

    class Config:
        from_attributes = True
