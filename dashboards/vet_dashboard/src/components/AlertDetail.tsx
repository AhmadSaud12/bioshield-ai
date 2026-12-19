import { useState } from 'react';
import { api } from '../services/api';
import { Card } from '@bioshield/shared';
import { Badge } from '@bioshield/shared';
import { AlertTriangle, CheckCircle, XCircle, ArrowUpRight, Clock } from 'lucide-react';

export function AlertDetail({ alertId, onBack }: { alertId: string; onBack: () => void }) {
  const [alert, setAlert] = useState<any>(null);
  const [loading, setLoading] = useState(true);
  const [actionLoading, setActionLoading] = useState<string | null>(null);

  useState(() => {
    api.getAlert(alertId)
      .then(setAlert)
      .finally(() => setLoading(false));
  });

  const handleAction = async (action: 'acknowledged' | 'escalated' | 'resolved') => {
    setActionLoading(action);
    try {
      const updated = await api.updateAlertStatus(alertId, action);
      setAlert(updated);
    } finally {
      setActionLoading(null);
    }
  };

  if (loading) return <div className="text-center py-12">Loading alert details...</div>;
  if (!alert) return <div className="text-center py-12 text-red-600">Alert not found</div>;

  const statusIcons = {
    new: AlertTriangle,
    acknowledged: Clock,
    escalated: ArrowUpRight,
    resolved: CheckCircle,
  };
  const StatusIcon = statusIcons[alert.status] || AlertTriangle;

  return (
    <div className="space-y-4">
      <button
        onClick={onBack}
        className="text-sm text-teal-600 hover:text-teal-700 font-medium"
      >
        ← Back to alerts
      </button>

      <Card>
        <div className="flex items-start justify-between mb-4">
          <div>
            <div className="flex items-center gap-3 mb-2">
              <h2 className="text-xl font-bold text-slate-900">{alert.title}</h2>
              <Badge level={alert.status === 'new' ? 'critical' : alert.status === 'escalated' ? 'high' : alert.status === 'acknowledged' ? 'medium' : 'low'}>
                {alert.status}
              </Badge>
            </div>
            <p className="text-slate-600">{alert.description}</p>
          </div>
          <div className="text-right">
            <div className="text-3xl font-bold text-slate-900">{alert.riskScore}</div>
            <div className="text-sm text-slate-500">Risk Score</div>
          </div>
        </div>

        <div className="grid grid-cols-2 md:grid-cols-4 gap-4 mb-6">
          <div className="bg-slate-50 rounded-lg p-3">
            <p className="text-xs text-slate-500 uppercase tracking-wider">Farm</p>
            <p className="font-semibold text-slate-900">{alert.farmName}</p>
          </div>
          <div className="bg-slate-50 rounded-lg p-3">
            <p className="text-xs text-slate-500 uppercase tracking-wider">District</p>
            <p className="font-semibold text-slate-900">{alert.district}</p>
          </div>
          <div className="bg-slate-50 rounded-lg p-3">
            <p className="text-xs text-slate-500 uppercase tracking-wider">Detected</p>
            <p className="font-semibold text-slate-900">{new Date(alert.detectedAt).toLocaleString()}</p>
          </div>
          <div className="bg-slate-50 rounded-lg p-3">
            <p className="text-xs text-slate-500 uppercase tracking-wider">Alert ID</p>
            <p className="font-semibold text-slate-900">{alert.id}</p>
          </div>
        </div>

        <div className="flex flex-wrap gap-3">
          {alert.status === 'new' && (
            <button
              onClick={() => handleAction('acknowledged')}
              disabled={actionLoading !== null}
              className="px-4 py-2 bg-teal-600 text-white rounded-lg hover:bg-teal-700 disabled:opacity-50 flex items-center gap-2"
            >
              <CheckCircle size={16} />
              {actionLoading === 'acknowledged' ? 'Processing...' : 'Acknowledge'}
            </button>
          )}
          {alert.status === 'acknowledged' && (
            <button
              onClick={() => handleAction('escalated')}
              disabled={actionLoading !== null}
              className="px-4 py-2 bg-orange-600 text-white rounded-lg hover:bg-orange-700 disabled:opacity-50 flex items-center gap-2"
            >
              <ArrowUpRight size={16} />
              {actionLoading === 'escalated' ? 'Processing...' : 'Escalate'}
            </button>
          )}
          {(alert.status === 'acknowledged' || alert.status === 'escalated') && (
            <button
              onClick={() => handleAction('resolved')}
              disabled={actionLoading !== null}
              className="px-4 py-2 bg-emerald-600 text-white rounded-lg hover:bg-emerald-700 disabled:opacity-50 flex items-center gap-2"
            >
              <CheckCircle size={16} />
              {actionLoading === 'resolved' ? 'Processing...' : 'Resolve'}
            </button>
          )}
        </div>
      </Card>

      <Card title="Contributing Factors">
        <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
          {alert.contributingFactors.map((factor: any) => (
            <div key={factor.id} className="border border-slate-200 rounded-lg p-4">
              <div className="flex items-center justify-between mb-2">
                <h4 className="font-semibold text-slate-900">{factor.name}</h4>
                <span className="text-lg font-bold text-teal-600">{factor.value} {factor.unit}</span>
              </div>
              <p className="text-sm text-slate-600">{factor.description}</p>
            </div>
          ))}
        </div>
      </Card>

      <Card title="Observed Symptoms">
        <div className="flex flex-wrap gap-2">
          {alert.symptoms.map((symptom: string, i: number) => (
            <span key={i} className="px-3 py-1 bg-red-50 text-red-700 rounded-full text-sm">
              {symptom}
            </span>
          ))}
        </div>
      </Card>

      {alert.acknowledgedAt && (
        <Card title="Timeline">
          <div className="space-y-3">
            <div className="flex items-center gap-3">
              <div className="w-2 h-2 rounded-full bg-teal-500" />
              <div>
                <p className="text-sm font-medium">Acknowledged</p>
                <p className="text-xs text-slate-500">{new Date(alert.acknowledgedAt).toLocaleString()}</p>
              </div>
            </div>
            {alert.escalatedAt && (
              <div className="flex items-center gap-3">
                <div className="w-2 h-2 rounded-full bg-orange-500" />
                <div>
                  <p className="text-sm font-medium">Escalated</p>
                  <p className="text-xs text-slate-500">{new Date(alert.escalatedAt).toLocaleString()}</p>
                </div>
              </div>
            )}
            {alert.resolvedAt && (
              <div className="flex items-center gap-3">
                <div className="w-2 h-2 rounded-full bg-emerald-500" />
                <div>
                  <p className="text-sm font-medium">Resolved</p>
                  <p className="text-xs text-slate-500">{new Date(alert.resolvedAt).toLocaleString()}</p>
                </div>
              </div>
            )}
          </div>
        </Card>
      )}
    </div>
  );
}
