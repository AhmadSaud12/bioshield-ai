from app.core.app import create_app
from app.routers import auth, logs, farms, risk_scores, alerts, contact_trace, quarantine_zones, public, zones, animals, samples, lab_referrals, escalations, vaccinations, treatments, weather, disease_trends, labs, advisories, outbreaks, vet_centers
from app.core.database import Base, engine

Base.metadata.create_all(bind=engine)

app = create_app()

app.include_router(auth.router)
app.include_router(logs.router)
app.include_router(farms.router)
app.include_router(risk_scores.router)
app.include_router(alerts.router)
app.include_router(contact_trace.router)
app.include_router(quarantine_zones.router)
app.include_router(public.router)
app.include_router(zones.router)
app.include_router(animals.router)
app.include_router(samples.router)
app.include_router(lab_referrals.router)
app.include_router(escalations.router)
app.include_router(vaccinations.router)
app.include_router(treatments.router)
app.include_router(weather.router)
app.include_router(disease_trends.router)
app.include_router(labs.router)
app.include_router(advisories.router)
app.include_router(outbreaks.router)
app.include_router(vet_centers.router)

@app.get("/health")
def health():
    return {"status": "ok"}
