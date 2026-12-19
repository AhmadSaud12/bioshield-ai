import { useState } from 'react';
import { useFarmHistory } from '../hooks/useApi';
import { Card } from '@bioshield/shared';
import { LineChart, Line, XAxis, YAxis, CartesianGrid, Tooltip, ResponsiveContainer, Legend } from 'recharts';
import { Activity, Droplets, Thermometer } from 'lucide-react';

export function FarmHistory({ farmId }: { farmId: string | null }) {
  const { history, loading } = useFarmHistory(farmId);

  if (!farmId) {
    return (
      <Card title="Farm History" subtitle="Select a farm to view historical data">
        <div className="text-center py-12 text-slate-500">
          <Activity size={48} className="mx-auto mb-3 opacity-30" />
          <p>Select a farm from the alert list to view detailed history</p>
        </div>
      </Card>
    );
  }

  if (loading) return <div className="text-center py-12">Loading farm history...</div>;
  if (!history) return <div className="text-center py-12 text-red-600">No history data available</div>;

  const chartData = history.dates.map((date, i) => ({
    date,
    mortality: history.mortality[i],
    feedIntake: history.feedIntake[i],
    waterIntake: history.waterIntake[i],
    temperature: history.temperature[i],
  }));

  return (
    <Card title="Farm History" subtitle={`Historical data for the selected farm over the last 30 days`}>
      <div className="space-y-6">
        <div>
          <h4 className="text-sm font-semibold text-slate-700 mb-3 flex items-center gap-2">
            <Thermometer size={16} className="text-orange-500" />
            Temperature Trend
          </h4>
          <ResponsiveContainer width="100%" height={200}>
            <LineChart data={chartData}>
              <CartesianGrid strokeDasharray="3 3" stroke="#e2e8f0" />
              <XAxis dataKey="date" tick={{ fontSize: 11 }} />
              <YAxis tick={{ fontSize: 11 }} />
              <Tooltip />
              <Line type="monotone" dataKey="temperature" stroke="#f97316" strokeWidth={2} dot={false} />
            </LineChart>
          </ResponsiveContainer>
        </div>

        <div>
          <h4 className="text-sm font-semibold text-slate-700 mb-3 flex items-center gap-2">
            <Activity size={16} className="text-teal-500" />
            Mortality Rate (%)
          </h4>
          <ResponsiveContainer width="100%" height={200}>
            <LineChart data={chartData}>
              <CartesianGrid strokeDasharray="3 3" stroke="#e2e8f0" />
              <XAxis dataKey="date" tick={{ fontSize: 11 }} />
              <YAxis tick={{ fontSize: 11 }} />
              <Tooltip />
              <Line type="monotone" dataKey="mortality" stroke="#ef4444" strokeWidth={2} dot={false} />
            </LineChart>
          </ResponsiveContainer>
        </div>

        <div>
          <h4 className="text-sm font-semibold text-slate-700 mb-3 flex items-center gap-2">
            <Droplets size={16} className="text-blue-500" />
            Feed & Water Intake
          </h4>
          <ResponsiveContainer width="100%" height={200}>
            <LineChart data={chartData}>
              <CartesianGrid strokeDasharray="3 3" stroke="#e2e8f0" />
              <XAxis dataKey="date" tick={{ fontSize: 11 }} />
              <YAxis tick={{ fontSize: 11 }} />
              <Tooltip />
              <Legend />
              <Line type="monotone" dataKey="feedIntake" name="Feed (g/bird/day)" stroke="#22c55e" strokeWidth={2} dot={false} />
              <Line type="monotone" dataKey="waterIntake" name="Water (ml/bird/day)" stroke="#3b82f6" strokeWidth={2} dot={false} />
            </LineChart>
          </ResponsiveContainer>
        </div>

        <div>
          <h4 className="text-sm font-semibold text-slate-700 mb-3">Key Events</h4>
          <div className="space-y-2">
            {history.events.map((event, i) => (
              <div key={i} className="flex items-center gap-3 p-3 bg-slate-50 rounded-lg">
                <div className={`w-2 h-2 rounded-full ${
                  event.severity === 'info' ? 'bg-blue-500' : event.severity === 'warning' ? 'bg-amber-500' : 'bg-red-500'
                }`} />
                <div className="flex-1">
                  <p className="text-sm font-medium text-slate-900">{event.description}</p>
                  <p className="text-xs text-slate-500">{event.date} - {event.type}</p>
                </div>
              </div>
            ))}
          </div>
        </div>
      </div>
    </Card>
  );
}
