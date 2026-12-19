import { mockData, initializeMockData } from '../utils/mockData';

let initialized = false;

function ensureInitialized() {
  if (!initialized) {
    initializeMockData();
    initialized = true;
  }
}

export const api = {
  async getFarms(): Promise<any[]> {
    ensureInitialized();
    await new Promise(resolve => setTimeout(resolve, 300));
    return mockData.farms;
  },

  async getFarm(id: string): Promise<any | null> {
    ensureInitialized();
    await new Promise(resolve => setTimeout(resolve, 200));
    return mockData.farms.find(f => f.id === id) || null;
  },

  async getOutbreakTrends(): Promise<any[]> {
    ensureInitialized();
    await new Promise(resolve => setTimeout(resolve, 300));
    return mockData.outbreakTrends;
  },

  async getComplianceRecords(filters?: { district?: string }): Promise<any[]> {
    ensureInitialized();
    await new Promise(resolve => setTimeout(resolve, 300));
    let records = [...mockData.complianceRecords];
    if (filters?.district) {
      records = records.filter(r => r.district === filters.district);
    }
    return records;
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

  async getAlerts(): Promise<any[]> {
    ensureInitialized();
    await new Promise(resolve => setTimeout(resolve, 300));
    return mockData.alerts.filter(a => a.status !== 'resolved');
  },
};
