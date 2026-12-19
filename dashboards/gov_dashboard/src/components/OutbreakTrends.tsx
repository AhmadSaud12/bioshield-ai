import { useState } from 'react';
import { useOutbreakTrends } from '../hooks/useApi';
import { Card } from '@bioshield/shared';
import { LineChart, Line, XAxis, YAxis, CartesianGrid, Tooltip, ResponsiveContainer, Legend } from 'recharts';
import { BarChart3 } from 'lucide-react';

export function OutbreakTrends() {
  const { trends, loading } = useOutbreakTrends();
  const [selectedDistrict, setSelectedDistrict] = useState<string>('all');

  if (loading) return <div className="text-center py-12">Loading trends...</div>;

  const districts = ['all', ...new Set(trends.map(t => t.district))];
  
  const filtered = selectedDistrict === 'all' 
    ? trends 
    : trends.filter(t => t.district === selectedDistrict);

  const totalCases = filtered.reduce((sum, t) => sum + t.cases, 0);
  const totalDeaths = filtered.reduce((sum, t) => sum + t.deaths, 0);
  const totalRecovered = filtered.reduce((sum, t) => sum + t.recovered, 0);

  return (
    <div className="space-y-4">
      <div className="grid grid-cols-3 gap-4">
        <Card>
          <div className="text-sm text-slate-500">Total Cases</div>
          <div className="text-2xl font-bold text-blue-600">{totalCases}</div>
        </Card>
        <Card>
          <div className="text-sm text-slate-500">Deaths</div>
          <div className="text-2xl font-bold text-red-600">{totalDeaths}</div>
        </Card>
        <Card>
          <div className="text-sm text-slate-500">Recovered</div>
          <div className="text-2xl font-bold text-emerald-600">{totalRecovered}</div>
        </Card>
      </div>

      <div className="flex gap-2">
        {districts.map(district => (
          <button
            key={district}
            onClick={() => setSelectedDistrict(district)}
            className={`px-4 py-2 rounded-lg text-sm font-medium transition-colors ${
              selectedDistrict === district
                ? 'bg-blue-50 text-blue-700 border border-blue-200'
                : 'bg-white text-slate-600 border border-slate-200 hover:bg-slate-50'
            }`}
          >
            {district === 'all' ? 'All Districts' : district}
          </button>
        ))}
      </div>

      <Card title="Outbreak Trends" subtitle="Cases, deaths, and recoveries over time">
        <ResponsiveContainer width="100%" height={400}>
          <LineChart data={filtered}>
            <CartesianGrid strokeDasharray="3 3" stroke="#e2e8f0" />
            <XAxis dataKey="date" tick={{ fontSize: 11 }} />
            <YAxis tick={{ fontSize: 11 }} />
            <Tooltip />
            <Legend />
            <Line type="monotone" dataKey="cases" name="Cases" stroke="#3b82f6" strokeWidth={2} dot={false} />
            <Line type="monotone" dataKey="deaths" name="Deaths" stroke="#ef4444" strokeWidth={2} dot={false} />
            <Line type="monotone" dataKey="recovered" name="Recovered" stroke="#22c55e" strokeWidth={2} dot={false} />
          </LineChart>
        </ResponsiveContainer>
      </Card>
    </div>
  );
}
