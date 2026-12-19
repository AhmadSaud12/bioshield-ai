import { useState } from 'react';
import { useAlerts } from '../hooks/useApi';
import { Badge } from '@bioshield/shared';
import { AlertTriangle, Search, Filter, RefreshCw } from 'lucide-react';

const statusColors: Record<string, 'low' | 'medium' | 'high' | 'critical' | 'info'> = {
  new: 'critical',
  acknowledged: 'medium',
  escalated: 'high',
  resolved: 'low',
};

export function AlertList({ onSelectAlert }: { onSelectAlert: (id: string) => void }) {
  const { alerts, loading, error } = useAlerts();
  const [search, setSearch] = useState('');
  const [statusFilter, setStatusFilter] = useState<string>('');
  const [farmFilter, setFarmFilter] = useState<string>('');

  const filtered = alerts.filter(alert => {
    if (search && !alert.title.toLowerCase().includes(search.toLowerCase()) && !alert.farmName.toLowerCase().includes(search.toLowerCase())) {
      return false;
    }
    if (statusFilter && alert.status !== statusFilter) return false;
    if (farmFilter && alert.farmId !== farmFilter) return false;
    return true;
  });

  const uniqueFarms = [...new Set(alerts.map(a => a.farmId))];

  if (loading) return <div className="flex items-center justify-center h-64">Loading alerts...</div>;
  if (error) return <div className="text-red-600">Error: {error}</div>;

  return (
    <div className="space-y-4">
      <div className="flex flex-col sm:flex-row gap-3">
        <div className="relative flex-1">
          <Search className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400" size={18} />
          <input
            type="text"
            placeholder="Search alerts or farms..."
            value={search}
            onChange={(e) => setSearch(e.target.value)}
            className="w-full pl-10 pr-4 py-2 border border-slate-300 rounded-lg focus:ring-2 focus:ring-teal-500 focus:border-teal-500 outline-none"
          />
        </div>
        <div className="relative">
          <Filter className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400" size={18} />
          <select
            value={statusFilter}
            onChange={(e) => setStatusFilter(e.target.value)}
            className="pl-10 pr-8 py-2 border border-slate-300 rounded-lg focus:ring-2 focus:ring-teal-500 outline-none appearance-none bg-white"
          >
            <option value="">All Statuses</option>
            <option value="new">New</option>
            <option value="acknowledged">Acknowledged</option>
            <option value="escalated">Escalated</option>
            <option value="resolved">Resolved</option>
          </select>
        </div>
        <select
          value={farmFilter}
          onChange={(e) => setFarmFilter(e.target.value)}
          className="px-4 py-2 border border-slate-300 rounded-lg focus:ring-2 focus:ring-teal-500 outline-none appearance-none bg-white"
        >
          <option value="">All Farms</option>
          {uniqueFarms.map(farmId => {
            const farm = alerts.find(a => a.farmId === farmId);
            return <option key={farmId} value={farmId}>{farm?.farmName}</option>;
          })}
        </select>
        <button className="p-2 border border-slate-300 rounded-lg hover:bg-slate-50 flex items-center gap-1 text-sm">
          <RefreshCw size={16} />
          Refresh
        </button>
      </div>

      <div className="space-y-3">
        {filtered.map(alert => (
          <div
            key={alert.id}
            onClick={() => onSelectAlert(alert.id)}
            className="bg-white rounded-xl shadow-sm border border-slate-200 p-4 hover:shadow-md transition-shadow cursor-pointer"
          >
            <div className="flex items-start justify-between">
              <div className="flex-1">
                <div className="flex items-center gap-3 mb-2">
                  <h4 className="font-semibold text-slate-900">{alert.title}</h4>
                  <Badge level={statusColors[alert.status]}>{alert.status}</Badge>
                </div>
                <p className="text-sm text-slate-600 mb-2">{alert.description}</p>
                <div className="flex items-center gap-4 text-sm text-slate-500">
                  <span className="flex items-center gap-1">
                    <AlertTriangle size={14} />
                    {alert.farmName}
                  </span>
                  <span>{alert.district} District</span>
                  <span>Risk: {alert.riskScore}/100</span>
                </div>
              </div>
              <div className="ml-4 text-right">
                <div className="text-2xl font-bold text-slate-900">{alert.riskScore}</div>
                <div className="text-xs text-slate-500">Risk Score</div>
              </div>
            </div>
          </div>
        ))}
      </div>
    </div>
  );
}
