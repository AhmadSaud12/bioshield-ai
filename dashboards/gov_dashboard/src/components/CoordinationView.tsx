import { useCoordinationInfo } from '../hooks/useApi';
import { Card } from '@bioshield/shared';
import { Users, MapPin, AlertTriangle, Package } from 'lucide-react';

export function CoordinationView() {
  const { info, loading } = useCoordinationInfo();

  if (loading) return <div className="text-center py-12">Loading coordination data...</div>;

  const statusColors = {
    stable: 'text-emerald-600 bg-emerald-50',
    watch: 'text-amber-600 bg-amber-50',
    critical: 'text-red-600 bg-red-50',
  };

  const totalFarms = info.reduce((sum, d) => sum + d.farms, 0);
  const totalAlerts = info.reduce((sum, d) => sum + d.alerts, 0);
  const totalResources = info.reduce((sum, d) => sum + d.resources, 0);

  return (
    <div className="space-y-4">
      <div className="grid grid-cols-2 md:grid-cols-4 gap-4">
        <Card>
          <div className="text-sm text-slate-500">Total Farms</div>
          <div className="text-2xl font-bold text-slate-900">{totalFarms}</div>
        </Card>
        <Card>
          <div className="text-sm text-slate-500">Active Alerts</div>
          <div className="text-2xl font-bold text-orange-600">{totalAlerts}</div>
        </Card>
        <Card>
          <div className="text-sm text-slate-500">Resources Deployed</div>
          <div className="text-2xl font-bold text-blue-600">{totalResources}</div>
        </Card>
        <Card>
          <div className="text-sm text-slate-500">Districts</div>
          <div className="text-2xl font-bold text-slate-900">{info.length}</div>
        </Card>
      </div>

      <Card title="Cross-District Coordination" subtitle="Resource allocation and status across regions">
        <div className="overflow-x-auto">
          <table className="w-full">
            <thead>
              <tr className="border-b border-slate-200">
                <th className="text-left py-3 px-4 text-sm font-semibold text-slate-700">District</th>
                <th className="text-left py-3 px-4 text-sm font-semibold text-slate-700">Farms</th>
                <th className="text-left py-3 px-4 text-sm font-semibold text-slate-700">Alerts</th>
                <th className="text-left py-3 px-4 text-sm font-semibold text-slate-700">Resources</th>
                <th className="text-left py-3 px-4 text-sm font-semibold text-slate-700">Status</th>
                <th className="text-left py-3 px-4 text-sm font-semibold text-slate-700">Action</th>
              </tr>
            </thead>
            <tbody>
              {info.map((item, i) => (
                <tr key={i} className="border-b border-slate-100 hover:bg-slate-50">
                  <td className="py-3 px-4">
                    <div className="flex items-center gap-2">
                      <MapPin size={16} className="text-slate-400" />
                      <span className="font-medium text-slate-900">{item.district}</span>
                    </div>
                  </td>
                  <td className="py-3 px-4 text-slate-600">{item.farms}</td>
                  <td className="py-3 px-4 text-slate-600">{item.alerts}</td>
                  <td className="py-3 px-4 text-slate-600">{item.resources}</td>
                  <td className="py-3 px-4">
                    <span className={`inline-flex items-center gap-1 px-2.5 py-0.5 rounded-full text-xs font-medium ${statusColors[item.status]}`}>
                      {item.status === 'stable' ? <Users size={12} /> : item.status === 'watch' ? <AlertTriangle size={12} /> : <Package size={12} />}
                      {item.status}
                    </span>
                  </td>
                  <td className="py-3 px-4">
                    <button className="text-blue-600 hover:text-blue-700 text-sm font-medium">
                      View Details
                    </button>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </Card>
    </div>
  );
}
