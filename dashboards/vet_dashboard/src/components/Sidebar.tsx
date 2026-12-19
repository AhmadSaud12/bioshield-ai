import { AlertTriangle, Shield, Map, Activity, FileText } from 'lucide-react';
import { Badge, StatCard } from '@bioshield/shared';

interface SidebarProps {
  alertsCount: number;
  criticalCount: number;
  farmsCount: number;
  quarantineCount: number;
}

export function Sidebar({ alertsCount, criticalCount, farmsCount, quarantineCount }: SidebarProps) {
  return (
    <div className="p-4">
      <div className="flex items-center gap-2 mb-6">
        <Shield className="text-teal-600" size={28} />
        <div>
          <h1 className="text-lg font-bold text-slate-900">BioShield-AI</h1>
          <p className="text-xs text-slate-500">Veterinarian Dashboard</p>
        </div>
      </div>

      <nav className="space-y-1 mb-6">
        <a href="#" className="flex items-center gap-3 px-3 py-2 rounded-lg bg-teal-50 text-teal-700 font-medium">
          <Activity size={18} />
          Alerts
        </a>
        <a href="#" className="flex items-center gap-3 px-3 py-2 rounded-lg text-slate-600 hover:bg-slate-50">
          <Map size={18} />
          Quarantine Map
        </a>
        <a href="#" className="flex items-center gap-3 px-3 py-2 rounded-lg text-slate-600 hover:bg-slate-50">
          <FileText size={18} />
          Reports
        </a>
      </nav>

      <div className="space-y-3">
        <StatCard title="Active Alerts" value={alertsCount} icon={<AlertTriangle size={20} className="text-red-500" />} />
        <StatCard title="Critical Alerts" value={criticalCount} icon={<Shield size={20} className="text-orange-500" />} />
        <StatCard title="Monitored Farms" value={farmsCount} icon={<Map size={20} className="text-blue-500" />} />
        <StatCard title="Quarantine Zones" value={quarantineCount} icon={<FileText size={20} className="text-purple-500" />} />
      </div>
    </div>
  );
}
