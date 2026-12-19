import type { Farm, Alert, FarmHistory, ContactTracingNode, ContactTracingEdge, QuarantineZone, QRScanResult } from '../types';

const DISTRICTS = ['North', 'South', 'East', 'West', 'Central'];
const FARM_NAMES = [
  'Green Meadow Farms', 'Sunny Valley Ranch', 'Hilltop Poultry', 'River Bend Dairy',
  'Oak Creek Farm', 'Maple Leaf Ranch', 'Blue Sky Poultry', 'Golden Wheat Farm',
  'Cedar Grove Dairy', 'Pine Ridge Ranch', 'Sunflower Fields', 'Valley View Farm'
];

function randomInt(min: number, max: number): number {
  return Math.floor(Math.random() * (max - min + 1)) + min;
}

function randomFloat(min: number, max: number): number {
  return Math.random() * (max - min) + min;
}

function randomItem<T>(arr: T[]): T {
  return arr[Math.floor(Math.random() * arr.length)];
}

function generateFarms(count: number): Farm[] {
  return Array.from({ length: count }, (_, i) => ({
    id: `farm-${i + 1}`,
    name: `${randomItem(FARM_NAMES)} ${i + 1}`,
    location: `${randomInt(1, 999)} ${randomItem(['Main', 'Oak', 'Pine', 'Maple'])} ${randomItem(['St', 'Ave', 'Rd'])}`,
    lat: randomFloat(40.0, 42.0),
    lng: randomFloat(-75.0, -72.0),
    district: randomItem(DISTRICTS),
    size: randomInt(50, 500),
    animalCount: randomInt(100, 5000),
    riskLevel: randomItem(['low', 'medium', 'high', 'critical']),
    complianceScore: randomInt(60, 100),
    lastInspection: new Date(Date.now() - randomInt(0, 90) * 24 * 60 * 60 * 1000).toISOString().split('T')[0],
    owner: `Owner ${i + 1}`,
    contact: `+1-555-${randomInt(100, 999)}-${randomInt(1000, 9999)}`,
  }));
}

function generateAlerts(farms: Farm[]): Alert[] {
  const statuses: Alert['status'][] = ['new', 'acknowledged', 'escalated', 'resolved'];
  const alertTypes = [
    'Avian Influenza suspected', 'High mortality rate detected', 'Feed contamination alert',
    'Water quality issue', 'Temperature anomaly', 'Abnormal behavior pattern',
    'Vaccination overdue', 'Biosecurity breach detected', 'Unknown disease symptoms',
    'Equipment malfunction'
  ];
  const symptoms = [
    'Lethargy', 'Respiratory distress', 'Reduced feed intake', 'Diarrhea',
    'Nasal discharge', 'Swollen head', 'Drop in egg production', 'Coughing',
    'Sneezing', 'Loss of appetite', 'Decreased water consumption', 'Weight loss'
  ];

  return Array.from({ length: 25 }, (_, i) => {
    const farm = randomItem(farms);
    const status = randomItem(statuses);
    const riskScore = status === 'new' ? randomInt(70, 100) : status === 'escalated' ? randomInt(60, 95) : randomInt(30, 80);
    const detectedAt = new Date(Date.now() - randomInt(0, 30) * 24 * 60 * 60 * 1000).toISOString();
    
    return {
      id: `alert-${i + 1}`,
      title: randomItem(alertTypes),
      description: `Automated detection flagged potential health concern at ${farm.name}. Immediate investigation recommended.`,
      riskScore,
      status,
      farmId: farm.id,
      farmName: farm.name,
      district: farm.district,
      detectedAt,
      acknowledgedAt: status !== 'new' ? new Date(new Date(detectedAt).getTime() + randomInt(1, 12) * 60 * 60 * 1000).toISOString() : undefined,
      escalatedAt: status === 'escalated' ? new Date(new Date(detectedAt).getTime() + randomInt(1, 24) * 60 * 60 * 1000).toISOString() : undefined,
      resolvedAt: status === 'resolved' ? new Date(Date.now() - randomInt(1, 7) * 24 * 60 * 60 * 1000).toISOString() : undefined,
      contributingFactors: [
        { id: 'cf-1', name: 'Temperature', value: randomFloat(35, 42), unit: '°C', description: 'Average flock temperature deviation from baseline' },
        { id: 'cf-2', name: 'Humidity', value: randomFloat(40, 90), unit: '%', description: 'Relative humidity in housing units' },
        { id: 'cf-3', name: 'Feed Consumption', value: randomFloat(60, 120), unit: 'g/bird/day', description: 'Daily feed intake per bird' },
        { id: 'cf-4', name: 'Mortality Rate', value: randomFloat(0.1, 5), unit: '%', description: 'Daily mortality percentage' },
      ],
      symptoms: Array.from({ length: randomInt(2, 5) }, () => randomItem(symptoms)),
    };
  });
}

function generateFarmHistory(farmId: string): FarmHistory {
  const days = 30;
  const dates = Array.from({ length: days }, (_, i) => {
    const d = new Date();
    d.setDate(d.getDate() - (days - 1 - i));
    return d.toISOString().split('T')[0];
  });

  const baseMortality = randomFloat(0.1, 1.5);
  const baseFeed = randomFloat(100, 150);
  const baseWater = randomFloat(200, 300);
  const baseTemp = randomFloat(20, 25);

  return {
    farmId,
    dates,
    mortality: dates.map((_, i) => Math.max(0, baseMortality + Math.sin(i * 0.3) * 0.5 + randomFloat(-0.2, 0.2))),
    feedIntake: dates.map((_, i) => baseFeed + Math.sin(i * 0.2) * 10 + randomFloat(-5, 5)),
    waterIntake: dates.map((_, i) => baseWater + Math.sin(i * 0.2) * 15 + randomFloat(-5, 5)),
    temperature: dates.map((_, i) => baseTemp + Math.sin(i * 0.1) * 2 + randomFloat(-0.5, 0.5)),
    events: [
      { date: dates[5], type: 'vaccination', description: 'Routine Newcastle disease vaccination', severity: 'info' },
      { date: dates[12], type: 'inspection', description: 'Monthly health inspection passed', severity: 'info' },
      { date: dates[18], type: 'transport', description: 'Flock transport to processing facility', severity: 'info' },
    ],
  };
}

function generateContactTracing(farms: Farm[]): { nodes: ContactTracingNode[]; edges: ContactTracingEdge[] } {
  const nodes: ContactTracingNode[] = farms.slice(0, 10).map((farm, i) => ({
    id: farm.id,
    farmId: farm.id,
    farmName: farm.name,
    riskLevel: farm.riskLevel,
    x: randomInt(100, 500),
    y: randomInt(100, 400),
  }));

  const edges: ContactTracingEdge[] = [];
  const edgeTypes: ContactTracingEdge['type'][] = ['transport', 'human_contact', 'shared_equipment', 'wildlife'];

  for (let i = 0; i < nodes.length; i++) {
    const numEdges = randomInt(1, 3);
    for (let j = 0; j < numEdges; j++) {
      const targetIndex = (i + j + 1) % nodes.length;
      edges.push({
        id: `edge-${i}-${j}`,
        source: nodes[i].id,
        target: nodes[targetIndex].id,
        type: randomItem(edgeTypes),
        date: new Date(Date.now() - randomInt(0, 30) * 24 * 60 * 60 * 1000).toISOString().split('T')[0],
      });
    }
  }

  return { nodes, edges };
}

function generateQuarantineZones(farms: Farm[]): QuarantineZone[] {
  return farms
    .filter(f => f.riskLevel === 'high' || f.riskLevel === 'critical')
    .slice(0, 8)
    .map(farm => ({
      id: `zone-${farm.id}`,
      farmId: farm.id,
      farmName: farm.name,
      center: [farm.lat, farm.lng],
      radius: randomInt(500, 2000),
      status: randomItem(['active', 'active', 'lifted', 'pending']),
      startDate: new Date(Date.now() - randomInt(1, 14) * 24 * 60 * 60 * 1000).toISOString().split('T')[0],
      endDate: randomItem([undefined, new Date(Date.now() + randomInt(1, 7) * 24 * 60 * 60 * 1000).toISOString().split('T')[0]]),
    }));
}

function generateQRResult(): QRScanResult {
  const farms: Farm[] = generateFarms(100);
  const farm = randomItem(farms);
  return {
    farmId: farm.id,
    farmName: farm.name,
    location: farm.location,
    certification: randomItem(['USDA Organic', 'Non-GMO Verified', 'Animal Welfare Approved', 'Global G.A.P.', 'BRCGS Food Safety']),
    lastInspection: farm.lastInspection,
    riskLevel: farm.riskLevel,
  };
}

export const mockData = {
  farms: generateFarms(50),
  alerts: [] as Alert[],
  farmHistory: {} as Record<string, FarmHistory>,
  contactTracing: { nodes: [], edges: [] } as { nodes: ContactTracingNode[]; edges: ContactTracingEdge[] },
  quarantineZones: [] as QuarantineZone[],
  qrResult: {} as QRScanResult,
  complianceRecords: [] as any[],
  outbreakTrends: [] as any[],
  coordinationInfo: [] as any[],
};

export function initializeMockData() {
  mockData.alerts = generateAlerts(mockData.farms);
  mockData.farms.forEach(farm => {
    mockData.farmHistory[farm.id] = generateFarmHistory(farm.id);
  });
  const ct = generateContactTracing(mockData.farms);
  mockData.contactTracing = ct;
  mockData.quarantineZones = generateQuarantineZones(mockData.farms);
  mockData.qrResult = generateQRResult();
  
  mockData.complianceRecords = mockData.farms.slice(0, 20).map(farm => ({
    farmId: farm.id,
    farmName: farm.name,
    district: farm.district,
    lastAuditDate: new Date(Date.now() - randomInt(0, 180) * 24 * 60 * 60 * 1000).toISOString().split('T')[0],
    score: randomInt(60, 100),
    violations: randomInt(0, 5),
    status: randomItem(['compliant', 'compliant', 'warning', 'non-compliant']),
  }));

  const days = 30;
  mockData.outbreakTrends = Array.from({ length: days }, (_, i) => {
    const date = new Date(Date.now() - (days - 1 - i) * 24 * 60 * 60 * 1000).toISOString().split('T')[0];
    return {
      date,
      district: randomItem(DISTRICTS),
      cases: randomInt(0, 15),
      deaths: randomInt(0, 3),
      recovered: randomInt(0, 10),
    };
  });

  mockData.coordinationInfo = DISTRICTS.map(district => ({
    district,
    farms: randomInt(50, 200),
    alerts: randomInt(5, 50),
    resources: randomInt(20, 100),
    status: randomItem(['stable', 'stable', 'watch', 'critical']),
  }));
}
