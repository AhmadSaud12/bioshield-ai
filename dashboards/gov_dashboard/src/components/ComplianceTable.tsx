import { useState } from 'react';
import { useComplianceRecords } from '../hooks/useApi';
import { Card } from '@bioshield/shared';
import { Search, Download } from 'lucide-react';

export function ComplianceTable() {
  const { records, loading } = useComplianceRecords();
  const [search, setSearch] = useState('');
  const [districtFilter, setDistrictFilter] = useState('');

  if (loading) return <div className="text-center py-12">Loading compliance data...</div>;

  const districts = [...new Set(records.map(r => r.district))];
  
  const filtered = records.filter(record => {
    if (search && !record.farmName.toLowerCase().includes(search.toLowerCase())) return false;
    if (districtFilter && record.district !== districtFilter) return false;
    return true;
  });

  const statusColors = {
    compliant: 'bg-emerald-100 text-emerald-700',
    warning: 'bg-amber-100 text-amber-700',
    'non-compliant': 'bg-red-100 text-red-700',
  };

  const avgScore = records.reduce((sum, r) => sum + r.score, 0) / records.length;
  const compliantCount = records.filter(r => r.status === 'compliant').length;

  return (
    <div className="space-y-4">
      <div className="grid grid-cols-3 gap-4">
        <Card>
          <div className="text-sm text-slate-500">Average Score</div>
          <div className="text-2xl font-bold text-slate-900">{avgScore.toFixed(1)}%</div>
        </Card>
        <Card>
          <div className="text-sm text-slate-500">Compliant</div>
          <div className="text-2xl font-bold text-emerald-600">{compliantCount}/{records.length}</div>
        </Card>
        <Card>
          <div className="text-sm text-slate-500">Non-Compliant</div>
          <div className="text-2xl font-bold text-red-600">{records.filter(r => r.status === 'non-compliant').length}</div>
        </Card>
      </div>

      <Card title="Farm Compliance Summary">
        <div className="flex flex-col sm:flex-row gap-3 mb-4">
          <div className="relative flex-1">
            <Search className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400" size={18} />
            <input
              type="text"
              placeholder="Search farms..."
              value={search}
              onChange={(e) => setSearch(e.target.value)}
              className="w-full pl-10 pr-4 py-2 border border-slate-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 outline-none"
            />
          </div>
          <select
            value={districtFilter}
            onChange={(e) => setDistrictFilter(e.target.value)}
            className="px-4 py-2 border border-slate-300 rounded-lg focus:ring-2 focus:ring-blue-500 outline-none appearance-none bg-white"
          >
            <option value="">All Districts</option>
            {districts.map(d => <option key={d} value={d}>{d}</option>)}
          </select>
          <button className="px-4 py-2 border border-slate-300 rounded-lg hover:bg-slate-50 flex items-center gap-2">
            <Download size={16} />
            Export
          </button>
        </div>

        <div className="overflow-x-auto">
          <table className="w-full">
            <thead>
              <tr className="border-b border-slate-200">
                <th className="text-left py-3 px-4 text-sm font-semibold text-slate-700">Farm</th>
                <th className="text-left py-3 px-4 text-sm font-semibold text-slate-700">District</th>
                <th className="text-left py-3 px-4 text-sm font-semibold text-slate-700">Score</th>
                <th className="text-left py-3 px-4 text-sm font-semibold text-slate-700">Violations</th>
                <th className="text-left py-3 px-4 text-sm font-semibold text-slate-700">Last Audit</th>
                <th className="text-left py-3 px-4 text-sm font-semibold text-slate-700">Status</th>
              </tr>
            </thead>
            <tbody>
              {filtered.map((record, i) => (
                <tr key={i} className="border-b border-slate-100 hover:bg-slate-50">
                  <td className="py-3 px-4 font-medium text-slate-900">{record.farmName}</td>
                  <td className="py-3 px-4 text-slate-600">{record.district}</td>
                  <td className="py-3 px-4">
                    <div className="flex items-center gap-2">
                      <div className="w-16 h-2 bg-slate-200 rounded-full overflow-hidden">
                        <div
                          className={`h-full rounded-full ${record.score >= 80 ? 'bg-emerald-500' : record.score >= 60 ? 'bg-amber-500' : 'bg-red-500'}`}
                          style={{ width: `${record.score}%` }}
                        />
                      </div>
                      <span className="text-sm text-slate-600">{record.score}%</span>
                    </div>
                  </td>
                  <td className="py-3 px-4 text-slate-600">{record.violations}</td>
                  <td className="py-3 px-4 text-slate-600">{record.lastAuditDate}</td>
                  <td className="py-3 px-4">
                    <span className={`inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium ${statusColors[record.status]}`}>
                      {record.status}
                    </span>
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
