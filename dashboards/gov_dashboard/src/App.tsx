import { useState } from 'react';
import { Layout } from '@bioshield/shared';
import { RegionalMap, OutbreakTrends, CoordinationView, ComplianceTable, QRScanner } from './components';
import { Activity, Map, BarChart3, Users, ScanLine, Cloud, Wind } from 'lucide-react';

type View = 'map' | 'trends' | 'coordination' | 'compliance' | 'qr' | 'weather' | 'advisories';

export default function App() {
  const [currentView, setCurrentView] = useState<View>('map');

  const renderContent = () => {
    switch (currentView) {
      case 'map':
        return <RegionalMap />;
      case 'trends':
        return <OutbreakTrends />;
      case 'coordination':
        return <CoordinationView />;
      case 'compliance':
        return <ComplianceTable />;
      case 'qr':
        return <QRScanner />;
      case 'weather':
        return <OutbreakTrends />;
      case 'advisories':
        return <ComplianceTable />;
      default:
        return <RegionalMap />;
    }
  };

  return (
    <Layout
      header={
        <div className="flex items-center justify-between px-6 py-4">
          <div>
            <h1 className="text-xl font-bold text-slate-900">BioShield-AI</h1>
            <p className="text-sm text-slate-500">Government Dashboard — Regional Biosecurity Overview</p>
          </div>
          <div className="text-sm text-slate-500">Last updated: {new Date().toLocaleString()}</div>
        </div>
      }
    >
      <div className="mb-4">
        <nav className="flex flex-wrap gap-1 bg-white p-1 rounded-lg border border-slate-200 w-fit">
          {[
            { key: 'map', label: 'Regional Map', icon: Map },
            { key: 'trends', label: 'Outbreak Trends', icon: BarChart3 },
            { key: 'coordination', label: 'Coordination', icon: Users },
            { key: 'compliance', label: 'Compliance', icon: Activity },
            { key: 'qr', label: 'QR Scanner', icon: ScanLine },
            { key: 'weather', label: 'Weather', icon: Cloud },
            { key: 'advisories', label: 'Advisories', icon: Wind },
          ].map(item => (
            <button
              key={item.key}
              onClick={() => setCurrentView(item.key as View)}
              className={`flex items-center gap-2 px-4 py-2 rounded-md text-sm font-medium transition-colors ${
                currentView === item.key
                  ? 'bg-blue-50 text-blue-700'
                  : 'text-slate-600 hover:text-slate-900'
              }`}
            >
              <item.icon size={16} />
              {item.label}
            </button>
          ))}
        </nav>
      </div>
      {renderContent()}
    </Layout>
  );
}
