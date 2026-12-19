import { useContactTracing } from '../hooks/useApi';
import { Card } from '@bioshield/shared';
import ReactFlow, { Node, Edge, Background, Controls, MiniMap, MarkerType } from 'reactflow';
import 'reactflow/dist/style.css';
import { AlertTriangle, Shield, Activity, MapPin } from 'lucide-react';

const nodeColors = {
  low: '#22c55e',
  medium: '#f59e0b',
  high: '#f97316',
  critical: '#ef4444',
};

export function ContactGraph() {
  const { nodes, edges, loading } = useContactTracing();

  if (loading) return <div className="text-center py-12">Loading contact graph...</div>;

  const flowNodes: Node[] = nodes.map(node => ({
    id: node.id,
    position: { x: node.x, y: node.y },
    data: {
      label: (
        <div className="px-3 py-2 bg-white rounded-lg shadow-md border-2" style={{ borderColor: nodeColors[node.riskLevel] }}>
          <div className="font-semibold text-sm text-slate-900">{node.farmName}</div>
          <div className="text-xs text-slate-500 capitalize">{node.riskLevel} risk</div>
        </div>
      ),
    },
    style: { width: 180 },
  }));

  const flowEdges: Edge[] = edges.map(edge => ({
    id: edge.id,
    source: edge.source,
    target: edge.target,
    label: edge.type.replace('_', ' '),
    animated: edge.type === 'transport',
    style: { stroke: '#94a3b8', strokeWidth: 2 },
    markerEnd: { type: MarkerType.ArrowClosed, color: '#94a3b8' },
  }));

  const edgeTypes: Record<string, { color: string; label: string }> = {
    transport: { color: '#3b82f6', label: 'Transport' },
    human_contact: { color: '#8b5cf6', label: 'Human Contact' },
    shared_equipment: { color: '#f59e0b', label: 'Shared Equipment' },
    wildlife: { color: '#22c55e', label: 'Wildlife' },
  };

  return (
    <Card title="Contact Tracing Network" subtitle="Disease transmission pathways between farms">
      <div className="h-[600px]">
        <ReactFlow
          nodes={flowNodes}
          edges={flowEdges}
          fitView
          attributionPosition="bottom-left"
        >
          <Background color="#cbd5e1" gap={16} />
          <Controls />
          <MiniMap 
            nodeColor={(node) => nodeColors[nodes.find(n => n.id === node.id)?.riskLevel || 'low']}
            maskColor="rgba(0, 0, 0, 0.1)"
          />
        </ReactFlow>
      </div>
      <div className="flex flex-wrap gap-3 mt-4">
        {Object.entries(edgeTypes).map(([key, { color, label }]) => (
          <div key={key} className="flex items-center gap-2 text-sm">
            <div className="w-4 h-0.5" style={{ backgroundColor: color }} />
            <span className="text-slate-600">{label}</span>
          </div>
        ))}
      </div>
    </Card>
  );
}
