# BioShield-AI API Documentation

## Base URL
```
http://localhost:8000/api/v1
```

## Authentication
All endpoints except `/auth/*` require a Bearer token in the `Authorization` header.

```
Authorization: Bearer <access_token>
```

## Endpoints

### Auth
| Method | Path               | Description                |
|--------|--------------------|----------------------------|
| POST   | `/auth/register`   | Register new user          |
| POST   | `/auth/token`      | Obtain access token        |
| GET    | `/auth/me`         | Get current user profile   |

### Facilities
| Method | Path               | Description                |
|--------|--------------------|----------------------------|
| GET    | `/facilities`      | List facilities            |
| POST   | `/facilities`      | Create facility            |
| GET    | `/facilities/{id}` | Get facility details       |
| PUT    | `/facilities/{id}` | Update facility            |

### Assessments
| Method | Path                          | Description                       |
|--------|-------------------------------|-----------------------------------|
| GET    | `/assessments`                | List assessments                  |
| POST   | `/assessments`                | Create assessment                 |
| GET    | `/assessments/{id}`           | Get assessment details            |
| POST   | `/assessments/{id}/submit`    | Submit assessment for scoring     |

### Risk Scores
| Method | Path                                  | Description                          |
|--------|---------------------------------------|--------------------------------------|
| GET    | `/risk-scores/{assessment_id}`        | Get ML-computed risk score           |
| POST   | `/risk-scores/{assessment_id}/recalc` | Trigger recalculation                |

### Reports
| Method | Path                            | Description                     |
|--------|---------------------------------|---------------------------------|
| GET    | `/reports/summary`              | Executive summary report        |
| GET    | `/reports/compliance/{id}`      | Facility compliance report      |
| GET    | `/reports/export/{report_id}`   | Export report as PDF/CSV        |

### Audit
| Method | Path             | Description            |
|--------|------------------|------------------------|
| GET    | `/audit/logs`    | List audit logs        |
| GET    | `/audit/logs/export` | Export audit logs  |

## Health
| Method | Path      | Description |
|--------|-----------|-------------|
| GET    | `/health` | Health check |
