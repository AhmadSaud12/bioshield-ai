# BioShield-AI Architecture

## Overview
BioShield-AI is a biosecurity risk assessment platform with a microservices-oriented architecture.

## Components

### Frontend (Mobile/Web)
- Flutter mobile app
- React admin dashboard

### Backend API
- FastAPI service
- JWT authentication
- PostgreSQL + PostGIS for geospatial queries

### ML Worker
- Background risk scoring service
- Model versioning and drift detection
- Async task queue via Redis

### Data Layer
- PostgreSQL for transactional data
- Redis for caching and task queue
- S3-compatible object storage for reports

## Data Flow

1. User submits assessment via mobile app
2. Backend validates and stores assessment
3. ML worker picks up assessment via Redis queue
4. Risk score computed and stored
5. Notification sent to user
6. Admin reviews via dashboard

## Network
All services communicate via `bioshield-network` (bridge network). No ports are exposed externally except the API gateway.

## Security
- HTTPS everywhere
- JWT with short expiry
- Role-based access control (RBAC)
- Audit logging for all mutations
