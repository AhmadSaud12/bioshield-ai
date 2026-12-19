# BioShield-AI Dashboards

A comprehensive web dashboard module for BioShield-AI with separate interfaces for veterinarians and government authorities.

## Architecture

```
dashboards/
├── shared/                    # Shared component library and utilities
│   ├── src/
│   │   ├── components/        # Reusable UI components
│   │   ├── types/             # TypeScript type definitions
│   │   └── utils/             # Mock data generators
├── vet_dashboard/             # Veterinarian dashboard
│   ├── src/
│   │   ├── components/        # Vet-specific components
│   │   ├── hooks/             # Custom React hooks
│   │   ├── services/          # API service layer
│   │   └── data/              # Data access layer
└── gov_dashboard/             # Government dashboard
    ├── src/
    │   ├── components/        # Gov-specific components
    │   ├── hooks/             # Custom React hooks
    │   ├── services/          # API service layer
    │   └── data/              # Data access layer
```

## Prerequisites

- Node.js 18+
- npm or yarn

## Installation

```bash
# Install dependencies for all packages
cd dashboards/shared && npm install && cd ../..
cd dashboards/vet_dashboard && npm install && cd ../..
cd dashboards/gov_dashboard && npm install && cd ../..

# Or install all at once from the root
cd dashboards && npm install
```

## Development

### Vet Dashboard
```bash
cd dashboards/vet_dashboard
npm run dev
```
Opens at http://localhost:5173

### Government Dashboard
```bash
cd dashboards/gov_dashboard
npm run dev
```
Opens at http://localhost:5174

## Features

### Veterinarian Dashboard
- **Alert List**: Ranked by risk score with filtering by status and farm
- **Farm History**: Drill-down charts showing mortality, feed intake, and temperature trends
- **Contact Tracing**: Interactive graph visualization of disease transmission pathways
- **Quarantine Map**: Leaflet-based map showing quarantine zones and farm locations
- **Alert Detail**: Contributing factors, symptoms, and action buttons (Acknowledge/Escalate/Resolve)

### Government Dashboard
- **Regional Map**: All farms color-coded by risk level with popup details
- **Outbreak Trends**: Line charts showing cases, deaths, and recoveries over time
- **Cross-District Coordination**: Table view with resource allocation and status
- **Farm Compliance**: Summary table with scores, violations, and audit dates
- **QR Scanner**: Simulated QR code scanner for farm-to-fork verification

## Tech Stack

- React 18 + TypeScript
- Vite 5 for bundling
- Tailwind CSS for styling
- Leaflet + React-Leaflet for maps
- Recharts for charts
- ReactFlow for contact tracing graph
- Lucide React for icons

## Demo Mode

Both dashboards run in demo mode by default with mock data. The API service layer automatically falls back to generated mock data if no backend is available.

To generate fresh mock data:
```typescript
import { initializeMockData } from '@bioshield/shared';
initializeMockData();
```

## Production Build

```bash
cd dashboards/vet_dashboard && npm run build
cd dashboards/gov_dashboard && npm run build
```

Builds will be output to `dist/` directories.

## API Integration

The service layers in `src/services/api.ts` are designed to be easily swapped for real API calls. Replace the mock implementations with fetch/axios calls to your backend endpoints.

Current endpoints (mock):
- `GET /alerts` - List alerts with optional filters
- `GET /alerts/:id` - Get alert details
- `GET /farms` - List all farms
- `GET /farms/:id/history` - Get farm historical data
- `GET /contact-tracing` - Get contact tracing graph
- `GET /quarantine-zones` - Get quarantine zones
- `GET /compliance` - Get compliance records
- `GET /outbreak-trends` - Get trend data
- `POST /scan-qr` - Scan and verify QR code
- `PATCH /alerts/:id/status` - Update alert status

## License

Proprietary - BioShield-AI
