import { MapContainer, TileLayer, CircleMarker, Popup, useMap } from 'react-leaflet';
import { useFarms } from '../hooks/useApi';
import { Card } from '@bioshield/shared';
import { useEffect } from 'react';

function MapBounds({ farms }: { farms: any[] }) {
  const map = useMap();
  useEffect(() => {
    if (farms.length > 0) {
      const bounds = farms.map(f => [f.lat, f.lng] as [number, number]);
      map.fitBounds(bounds, { padding: [50, 50] });
    }
  }, [farms, map]);
  return null;
}

const riskColors = {
  low: '#22c55e',
  medium: '#f59e0b',
  high: '#f97316',
  critical: '#ef4444',
};

export function RegionalMap() {
  const { farms, loading } = useFarms();

  if (loading) return <div className="text-center py-12">Loading map...</div>;

  const center: [number, number] = farms.length > 0 ? [farms[0].lat, farms[0].lng] : [40.7128, -74.0060];

  const farmsByDistrict = farms.reduce((acc, farm) => {
    acc[farm.district] = (acc[farm.district] || 0) + 1;
    return acc;
  }, {} as Record<string, number>);

  const farmsByRisk = farms.reduce((acc, farm) => {
    acc[farm.riskLevel] = (acc[farm.riskLevel] || 0) + 1;
    return acc;
  }, {} as Record<string, number>);

  return (
    <div className="space-y-4">
      <div className="grid grid-cols-2 md:grid-cols-4 gap-4">
        <Card>
          <div className="text-sm text-slate-500">Total Farms</div>
          <div className="text-2xl font-bold text-slate-900">{farms.length}</div>
        </Card>
        <Card>
          <div className="text-sm text-slate-500">Low Risk</div>
          <div className="text-2xl font-bold text-emerald-600">{farmsByRisk.low || 0}</div>
        </Card>
        <Card>
          <div className="text-sm text-slate-500">High Risk</div>
          <div className="text-2xl font-bold text-orange-600">{farmsByRisk.high || 0}</div>
        </Card>
        <Card>
          <div className="text-sm text-slate-500">Critical</div>
          <div className="text-2xl font-bold text-red-600">{farmsByRisk.critical || 0}</div>
        </Card>
      </div>

      <Card title="Regional Farm Risk Map" subtitle="All monitored farms color-coded by risk level">
        <div className="h-[500px]">
          <MapContainer center={center} zoom={10} style={{ height: '100%', width: '100%', borderRadius: '0.75rem' }}>
            <TileLayer
              attribution='&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a>'
              url="https://{s}.basemaps.cartocdn.com/light_all/{z}/{x}/{y}{r}.png"
            />
            <MapBounds farms={farms} />

            {farms.map(farm => (
              <CircleMarker
                key={farm.id}
                center={[farm.lat, farm.lng]}
                radius={10}
                pathOptions={{
                  color: riskColors[farm.riskLevel],
                  fillColor: riskColors[farm.riskLevel],
                  fillOpacity: 0.8,
                  weight: 2,
                }}
              >
                <Popup>
                  <div className="p-2">
                    <h3 className="font-semibold text-slate-900">{farm.name}</h3>
                    <p className="text-sm text-slate-600">{farm.district} District</p>
                    <p className="text-sm text-slate-600">Risk: {farm.riskLevel}</p>
                    <p className="text-sm text-slate-600">Animals: {farm.animalCount}</p>
                    <p className="text-sm text-slate-600">Compliance: {farm.complianceScore}%</p>
                  </div>
                </Popup>
              </CircleMarker>
            ))}
          </MapContainer>
        </div>

        <div className="flex flex-wrap gap-4 mt-4">
          <div className="flex items-center gap-2 text-sm">
            <div className="w-4 h-4 rounded-full bg-emerald-500" />
            <span>Low Risk</span>
          </div>
          <div className="flex items-center gap-2 text-sm">
            <div className="w-4 h-4 rounded-full bg-amber-500" />
            <span>Medium Risk</span>
          </div>
          <div className="flex items-center gap-2 text-sm">
            <div className="w-4 h-4 rounded-full bg-orange-500" />
            <span>High Risk</span>
          </div>
          <div className="flex items-center gap-2 text-sm">
            <div className="w-4 h-4 rounded-full bg-red-500" />
            <span>Critical</span>
          </div>
        </div>
      </Card>
    </div>
  );
}
