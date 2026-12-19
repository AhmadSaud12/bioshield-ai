import { MapContainer, TileLayer, CircleMarker, Popup, useMap } from 'react-leaflet';
import { useQuarantineZones, useFarms } from '../hooks/useApi';
import { Card } from '@bioshield/shared';
import L from 'leaflet';
import { useEffect } from 'react';
import { Shield, AlertTriangle, MapPin } from 'lucide-react';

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

export function QuarantineMap() {
  const { zones, loading: zonesLoading } = useQuarantineZones();
  const { farms, loading: farmsLoading } = useFarms();

  if (zonesLoading || farmsLoading) return <div className="text-center py-12">Loading map...</div>;

  const center: [number, number] = farms.length > 0 ? [farms[0].lat, farms[0].lng] : [40.7128, -74.0060];

  const riskColors = {
    low: '#22c55e',
    medium: '#f59e0b',
    high: '#f97316',
    critical: '#ef4444',
  };

  const statusColors = {
    active: { fill: 'rgba(239, 68, 68, 0.2)', stroke: '#ef4444' },
    lifted: { fill: 'rgba(34, 197, 94, 0.2)', stroke: '#22c55e' },
    pending: { fill: 'rgba(245, 158, 11, 0.2)', stroke: '#f59e0b' },
  };

  return (
    <Card title="Quarantine Zones" subtitle="Active quarantine areas and farm locations">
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
              radius={8}
              pathOptions={{
                color: riskColors[farm.riskLevel],
                fillColor: riskColors[farm.riskLevel],
                fillOpacity: 0.7,
                weight: 2,
              }}
            >
              <Popup>
                <div className="p-2">
                  <h3 className="font-semibold text-slate-900">{farm.name}</h3>
                  <p className="text-sm text-slate-600">{farm.district} District</p>
                  <p className="text-sm text-slate-600">Size: {farm.size} acres</p>
                  <p className="text-sm text-slate-600">Animals: {farm.animalCount}</p>
                </div>
              </Popup>
            </CircleMarker>
          ))}

          {zones.map(zone => {
            const statusStyle = statusColors[zone.status];
            return (
              <CircleMarker
                key={zone.id}
                center={zone.center}
                radius={Math.sqrt(zone.radius) / 10}
                pathOptions={{
                  color: statusStyle.stroke,
                  fillColor: statusStyle.fill,
                  fillOpacity: 0.3,
                  weight: 2,
                  dashArray: zone.status === 'pending' ? '5, 5' : undefined,
                }}
              >
                <Popup>
                  <div className="p-2">
                    <h3 className="font-semibold text-slate-900">{zone.farmName}</h3>
                    <p className="text-sm text-slate-600 capitalize">Status: {zone.status}</p>
                    <p className="text-sm text-slate-600">Radius: {zone.radius}m</p>
                    <p className="text-sm text-slate-600">Started: {zone.startDate}</p>
                  </div>
                </Popup>
              </CircleMarker>
            );
          })}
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
          <span>Critical Risk</span>
        </div>
      </div>
    </Card>
  );
}
