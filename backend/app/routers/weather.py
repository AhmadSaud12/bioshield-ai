from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from app.core.database import get_db
from app.models.weather_data import WeatherData as WeatherDataModel
from app.schemas.weather_data import WeatherDataCreate, WeatherData
from app.core.auth import get_current_user

router = APIRouter()

@router.get("/", response_model=list[WeatherData])
def get_weather_data(zone_id: int = None, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    query = db.query(WeatherDataModel)
    if zone_id:
        query = query.filter(WeatherDataModel.zone_id == zone_id)
    return query.order_by(WeatherDataModel.recorded_at.desc()).all()

@router.post("/", response_model=WeatherData)
def create_weather_data(weather: WeatherDataCreate, db: Session = Depends(get_db), current_user = Depends(get_current_user)):
    db_weather = WeatherDataModel(**weather.dict())
    db.add(db_weather)
    db.commit()
    db.refresh(db_weather)
    return db_weather
