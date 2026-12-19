# BioShield-AI Backend

FastAPI backend for an offline-first biosecurity platform with PostGIS support, JWT auth, and role-based access.

## Setup

```bash
cd backend
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
cp .env.example .env
```

## Database

Install PostgreSQL with PostGIS extension:

```sql
CREATE DATABASE bioshield;
CREATE EXTENSION IF NOT EXISTS postgis;
```

Apply migrations:

```bash
alembic upgrade head
```

## Run

```bash
uvicorn app.main:app --reload
```

## Seed Demo Data

```bash
python scripts/seed.py
```

## API Docs

- Swagger: http://localhost:8000/docs
- ReDoc: http://localhost:8000/redoc

## Test Accounts

| Role | Email | Password |
|------|-------|----------|
| Owner | owner@bioshield.ai | owner123 |
| Vet | vet@bioshield.ai | vet123 |
| Gov Authority | gov@bioshield.ai | gov123 |
| Worker | worker1@bioshield.ai | worker123 |
