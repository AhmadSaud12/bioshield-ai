import { useState, useEffect } from 'react';
import { api } from '../services/api';

export function useAlerts(filters?: { status?: string; farmId?: string }) {
  const [alerts, setAlerts] = useState<any[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    let mounted = true;
    setLoading(true);
    api.getAlerts(filters)
      .then(data => { if (mounted) { setAlerts(data); setError(null); } })
      .catch(err => { if (mounted) setError(err.message); })
      .finally(() => { if (mounted) setLoading(false); });
    return () => { mounted = false; };
  }, [filters?.status, filters?.farmId]);

  return { alerts, loading, error };
}

export function useFarmHistory(farmId: string | null) {
  const [history, setHistory] = useState<any>(null);
  const [loading, setLoading] = useState(false);

  useEffect(() => {
    if (!farmId) return;
    setLoading(true);
    api.getFarmHistory(farmId)
      .then(data => setHistory(data))
      .finally(() => setLoading(false));
  }, [farmId]);

  return { history, loading };
}

export function useContactTracing() {
  const [data, setData] = useState<{ nodes: any[]; edges: any[] }>({ nodes: [], edges: [] });
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    api.getContactTracing()
      .then(setData)
      .finally(() => setLoading(false));
  }, []);

  return { ...data, loading };
}

export function useQuarantineZones() {
  const [zones, setZones] = useState<any[]>([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    api.getQuarantineZones()
      .then(setZones)
      .finally(() => setLoading(false));
  }, []);

  return { zones, loading };
}

export function useFarms() {
  const [farms, setFarms] = useState<any[]>([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    api.getFarms()
      .then(setFarms)
      .finally(() => setLoading(false));
  }, []);

  return { farms, loading };
}
