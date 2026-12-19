# BioShield-AI

Built for Smart India Hackathon. Cleared the college level; waiting on the next results.

Offline-first biosecurity auditing and disease early-warning platform for livestock and poultry farms.

## Architecture

```
bioshield-ai/
├── backend/           # FastAPI + PostgreSQL/PostGIS
├── mobile/            # Flutter offline-first mobile app
├── ml/                # XGBoost risk scoring + NetworkX contact tracing
├── dashboards/        # Vet & Government dashboards (React)
├── docker/            # Docker Compose & configs
├── scripts/           # Dev/seed scripts
└── docs/              # Documentation
```

## Quick Start

```bash
docker compose up -d
```

See individual module READMEs for development setup.

## Tech Stack

- **Mobile**: Flutter, Riverpod, drift (SQLite), connectivity_plus, mobile_scanner
- **Backend**: FastAPI, SQLAlchemy, Alembic, Pydantic, JWT
- **Database**: PostgreSQL + PostGIS
- **ML**: XGBoost, scikit-learn, NetworkX
- **Frontend**: React, TypeScript, Leaflet/MapLibre, Chart.js
- **Infra**: Docker Compose
