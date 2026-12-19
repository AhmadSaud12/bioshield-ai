# BioShield-AI Deployment Guide

## Prerequisites
- Docker 20.10+
- Docker Compose 2.0+
- 4GB+ RAM available

## Quick Start

1. Clone the repository:
   ```bash
   git clone <repo-url> && cd bioshield-ai
   ```

2. Configure environment:
   ```bash
   cp .env.example .env
   # Edit .env with secure values
   ```

3. Start services:
   ```bash
   make up
   ```

4. Seed demo data:
   ```bash
   make seed
   ```

## Production Deployment

### Environment Variables
Set all variables in `.env` and ensure `SECRET_KEY` is cryptographically random.

### Database
PostgreSQL with PostGIS extension is required. Use a managed service (RDS, Cloud SQL) for production.

### Scaling
- Backend: Scale horizontally behind a load balancer
- ML Worker: Use `docker-compose up --scale ml-worker=3` for parallel processing
- PostgreSQL: Read replicas for reporting queries

### Monitoring
- Expose metrics from backend on `/metrics`
- Use Prometheus + Grafana for dashboards
- Configure health checks in docker-compose

### SSL/TLS
Terminate TLS at the reverse proxy (nginx, Traefik, or cloud LB).

## Backup
```bash
docker exec bioshield-postgres pg_dump -U bioshield bioshield > backup.sql
```
