from fastapi import FastAPI

app = FastAPI(title="BioShield-AI ML Worker", version="0.1.0")


@app.get("/health")
def health():
    return {"status": "ok", "model": "v1.0.0"}


@app.post("/score")
def score(payload: dict):
    return {"assessment_id": payload.get("id"), "risk_score": 0.42}
