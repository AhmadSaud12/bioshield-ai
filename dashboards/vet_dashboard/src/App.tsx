import { useState } from 'react';
import { Layout } from '@bioshield/shared';
import { Sidebar } from './components';
import { AlertList, FarmHistory, ContactGraph, QuarantineMap, AlertDetail } from './components';

type View = 'cases' | 'alerts' | 'history' | 'contacts' | 'map' | 'detail';

export default function App() {
  const [currentView, setCurrentView] = useState<View>('cases');
  const [selectedAlertId, setSelectedAlertId] = useState<string | null>(null);

  const handleSelectAlert = (id: string) => {
    setSelectedAlertId(id);
    setCurrentView('detail');
  };

  const renderContent = () => {
    switch (currentView) {
      case 'cases':
        return <AlertList onSelectAlert={handleSelectAlert} />;
      case 'alerts':
        return <AlertList onSelectAlert={handleSelectAlert} />;
      case 'history':
        return <FarmHistory farmId={selectedAlertId ? selectedAlertId.replace('alert-', 'farm-') : null} />;
      case 'contacts':
        return <ContactGraph />;
      case 'map':
        return <QuarantineMap />;
      case 'detail':
        return selectedAlertId ? (
          <AlertDetail alertId={selectedAlertId} onBack={() => setCurrentView('alerts')} />
        ) : (
          <AlertList onSelectAlert={handleSelectAlert} />
        );
      default:
        return <AlertList onSelectAlert={handleSelectAlert} />;
    }
  };

  return (
    <Layout
      sidebar={
        <Sidebar
          alertsCount={25}
          criticalCount={8}
          farmsCount={50}
          quarantineCount={6}
        />
      }
      header={
        <div className="px-6 py-4">
          <h1 className="text-xl font-bold text-slate-900">Veterinarian Dashboard</h1>
          <p className="text-sm text-slate-500">Monitor cases, high-risk sheds, and escalated cases</p>
        </div>
      }
    >
      <div className="mb-4">
        <nav className="flex gap-1 bg-white p-1 rounded-lg border border-slate-200 w-fit">
          {[
            { key: 'cases', label: "Today's Cases" },
            { key: 'alerts', label: 'High-Risk Sheds' },
            { key: 'history', label: 'Farm History' },
            { key: 'contacts', label: 'Contact Tracing' },
            { key: 'map', label: 'Quarantine Map' },
          ].map(item => (
            <button
              key={item.key}
              onClick={() => setCurrentView(item.key as View)}
              className={`px-4 py-2 rounded-md text-sm font-medium transition-colors ${
                currentView === item.key
                  ? 'bg-teal-50 text-teal-700'
                  : 'text-slate-600 hover:text-slate-900'
              }`}
            >
              {item.label}
            </button>
          ))}
        </nav>
      </div>
      {renderContent()}
    </Layout>
  );
}
