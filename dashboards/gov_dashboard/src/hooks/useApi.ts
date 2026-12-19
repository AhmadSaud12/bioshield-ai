import { useState, useEffect } from 'react';
import { api } from '../services/api';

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

export function useOutbreakTrends() {
  const [trends, setTrends] = useState<any[]>([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    api.getOutbreakTrends()
      .then(setTrends)
      .finally(() => setLoading(false));
  }, []);

  return { trends, loading };
}

export function useComplianceRecords(filters?: { district?: string }) {
  const [records, setRecords] = useState<any[]>([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    api.getComplianceRecords(filters)
      .then(setRecords)
      .finally(() => setLoading(false));
  }, [filters?.district]);

  return { records, loading };
}

export function useCoordinationInfo() {
  const [info, setInfo] = useState<any[]>([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    api.getCoordinationInfo()
      .then(setInfo)
      .finally(() => setLoading(false));
  }, []);

  return { info, loading };
}

export function useQRScanner() {
  const [result, setResult] = useState<any>(null);
  const [scanning, setScanning] = useState(false);

  const scan = async () => {
    setScanning(true);
    try {
      const data = await api.scanQR();
      setResult(data);
    } finally {
      setScanning(false);
    }
  };

  return { result, scanning, scan };
}
