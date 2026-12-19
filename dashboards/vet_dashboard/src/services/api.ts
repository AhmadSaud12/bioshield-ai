import { mockData, initializeMockData } from '../data/mock';

let initialized = false;

function ensureInitialized() {
  if (!initialized) {
    initializeMockData();
    initialized = true;
  }
}

export const api = {
  async getAlerts(filters?: { status?: string; farmId?: string }): Promise<any[]> {
    ensureInitialized();
    await new Promise(resolve => setTimeout(resolve, 300));
    let alerts = [...mockData.alerts].sort((a, b) => b.riskScore - a.riskScore);
    if (filters?.status) {
      alerts = alerts.filter(a => a.status === filters.status);
    }
    if (filters?.farmId) {
      alerts = alerts.filter(a => a.farmId === filters.farmId);
    }
    return alerts;
  },

  async getAlert(id: string): Promise<any | null> {
    ensureInitialized();
    await new Promise(resolve => setTimeout(resolve, 200));
    return mockData.alerts.find(a => a.id === id) || null;
  },

  async getFarm(id: string): Promise<any | null> {
    ensureInitialized();
    await new Promise(resolve => setTimeout(resolve, 200));
    return mockData.farms.find(f => f.id === id) || null;
  },

  async getFarms(): Promise<any[]> {
    ensureInitialized();
    await new Promise(resolve => setTimeout(resolve, 300));
    return mockData.farms;
  },

  async getFarmHistory(farmId: string): Promise<any> {
    ensureInitialized();
    await new Promise(resolve => setTimeout(resolve, 300));
    return mockData.farmHistory[farmId] || null;
  },

  async getContactTracing(): Promise<{ nodes: any[]; edges: any[] }> {
    ensureInitialized();
    await new Promise(resolve => setTimeout(resolve, 300));
    return mockData.contactTracing;
  },

  async getQuarantineZones(): Promise<any[]> {
    ensureInitialized();
    await new Promise(resolve => setTimeout(resolve, 300));
    return mockData.quarantineZones;
  },

  async getComplianceRecords(): Promise<any[]> {
    ensureInitialized();
    await new Promise(resolve => setTimeout(resolve, 300));
    return mockData.complianceRecords;
  },

  async getOutbreakTrends(): Promise<any[]> {
    ensureInitialized();
    await new Promise(resolve => setTimeout(resolve, 300));
    return mockData.outbreakTrends;
  },

  async getCoordinationInfo(): Promise<any[]> {
    ensureInitialized();
    await new Promise(resolve => setTimeout(resolve, 300));
    return mockData.coordinationInfo;
  },

  async scanQR(): Promise<any> {
    ensureInitialized();
    await new Promise(resolve => setTimeout(resolve, 1500));
    return mockData.qrResult;
  },

  async updateAlertStatus(id: string, status: string): Promise<any> {
    ensureInitialized();
    await new Promise(resolve => setTimeout(resolve, 300));
    const alert = mockData.alerts.find(a => a.id === id);
    if (alert) {
      alert.status = status as any;
      if (status === 'acknowledged') alert.acknowledgedAt = new Date().toISOString();
      if (status === 'escalated') alert.escalatedAt = new Date().toISOString();
      if (status === 'resolved') alert.resolvedAt = new Date().toISOString();
    }
    return alert;
  },
};
