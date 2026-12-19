export interface Farm {
  id: string;
  name: string;
  location: string;
  lat: number;
  lng: number;
  district: string;
  size: number;
  animalCount: number;
  riskLevel: 'low' | 'medium' | 'high' | 'critical';
  complianceScore: number;
  lastInspection: string;
  owner: string;
  contact: string;
}

export interface Alert {
  id: string;
  title: string;
  description: string;
  riskScore: number;
  status: 'new' | 'acknowledged' | 'escalated' | 'resolved';
  farmId: string;
  farmName: string;
  district: string;
  detectedAt: string;
  acknowledgedAt?: string;
  escalatedAt?: string;
  resolvedAt?: string;
  contributingFactors: ContributingFactor[];
  symptoms: string[];
}

export interface ContributingFactor {
  id: string;
  name: string;
  value: number;
  unit: string;
  description: string;
}

export interface FarmHistory {
  farmId: string;
  dates: string[];
  mortality: number[];
  feedIntake: number[];
  waterIntake: number[];
  temperature: number[];
  events: FarmEvent[];
}

export interface FarmEvent {
  date: string;
  type: 'vaccination' | 'outbreak' | 'inspection' | 'transport' | 'quarantine';
  description: string;
  severity: 'info' | 'warning' | 'critical';
}

export interface ContactTracingNode {
  id: string;
  farmId: string;
  farmName: string;
  riskLevel: 'low' | 'medium' | 'high' | 'critical';
  x: number;
  y: number;
}

export interface ContactTracingEdge {
  id: string;
  source: string;
  target: string;
  type: 'transport' | 'human_contact' | 'shared_equipment' | 'wildlife';
  date: string;
}

export interface QuarantineZone {
  id: string;
  farmId: string;
  farmName: string;
  center: [number, number];
  radius: number;
  status: 'active' | 'lifted' | 'pending';
  startDate: string;
  endDate?: string;
}

export interface ComplianceRecord {
  farmId: string;
  farmName: string;
  district: string;
  lastAuditDate: string;
  score: number;
  violations: number;
  status: 'compliant' | 'warning' | 'non-compliant';
}

export interface OutbreakTrend {
  date: string;
  district: string;
  cases: number;
  deaths: number;
  recovered: number;
}

export interface CoordinationInfo {
  district: string;
  farms: number;
  alerts: number;
  resources: number;
  status: 'stable' | 'watch' | 'critical';
}

export interface QRScanResult {
  farmId: string;
  farmName: string;
  location: string;
  certification: string;
  lastInspection: string;
  riskLevel: 'low' | 'medium' | 'high' | 'critical';
}
