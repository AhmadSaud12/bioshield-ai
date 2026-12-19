"""Contact tracing service using NetworkX graph analysis."""

from collections import defaultdict
from datetime import datetime, timedelta
from typing import Dict, List, Optional, Set, Tuple

from ..config import ContactTracingConfig
from . import ExposureResult, MovementEvent

try:
    import networkx as nx
    HAS_NETWORKX = True
except ImportError:
    HAS_NETWORKX = False


class ContactTracingService:
    """Traces disease exposure through movement event graphs."""

    def __init__(self, config: Optional[ContactTracingConfig] = None):
        self.config = config or ContactTracingConfig()
        self.graph = None
        if HAS_NETWORKX:
            self.graph = nx.DiGraph()

    def build_graph(self, events: List[MovementEvent]) -> None:
        """Build a directed graph from movement events."""
        if not HAS_NETWORKX:
            raise ImportError("networkx is required. Install with: pip install networkx")

        self.graph = nx.DiGraph()
        sorted_events = sorted(events, key=lambda e: e.timestamp)

        for event in sorted_events:
            src_node = f"{event.source_type}:{event.source_id}"
            dst_node = f"{event.destination_type}:{event.destination_id}"

            if not self.graph.has_node(src_node):
                self.graph.add_node(src_node, entity_type=event.source_type, entity_id=event.source_id)
            if not self.graph.has_node(dst_node):
                self.graph.add_node(dst_node, entity_type=event.destination_type, entity_id=event.destination_id)

            self.graph.add_edge(
                src_node,
                dst_node,
                timestamp=event.timestamp,
                duration=event.duration_minutes,
                event_id=event.event_id,
            )

    def find_exposed_entities(
        self,
        source_entity_type: str,
        source_entity_id: str,
        start_time: Optional[datetime] = None,
        end_time: Optional[datetime] = None,
    ) -> List[ExposureResult]:
        """
        Find all entities exposed to a source within time/hop window.

        Args:
            source_entity_type: Type of source entity ('shed', 'worker', 'equipment')
            source_entity_id: ID of source entity
            start_time: Start of time window (default: config.time_window_hours ago)
            end_time: End of time window (default: now)

        Returns:
            Ranked list of exposure results
        """
        if not HAS_NETWORKX or self.graph is None:
            raise RuntimeError("Graph not built. Call build_graph() first.")

        source_node = f"{source_entity_type}:{source_entity_id}"
        if source_node not in self.graph:
            return []

        now = datetime.now()
        if end_time is None:
            end_time = now
        if start_time is None:
            start_time = end_time - timedelta(hours=self.config.time_window_hours)

        exposed = {}
        self._traverse(source_node, start_time, end_time, 0, exposed, [source_node])

        results = []
        for node, data in exposed.items():
            entity_type, entity_id = node.split(":", 1)
            results.append(ExposureResult(
                entity_type=entity_type,
                entity_id=entity_id,
                exposure_score=round(data["score"], 4),
                hop_distance=data["hops"],
                path=data["path"],
                exposure_time=data.get("exposure_time"),
            ))

        results.sort(key=lambda r: r.exposure_score, reverse=True)
        return results

    def _traverse(
        self,
        node: str,
        start_time: datetime,
        end_time: datetime,
        current_hops: int,
        exposed: dict,
        path: List[str],
    ) -> None:
        """Recursive BFS/DFS traversal with time window filtering."""
        if current_hops >= self.config.max_hops:
            return

        for successor in self.graph.successors(node):
            edges = self.graph[node][successor]
            ts = edges.get("timestamp")

            if ts is None or ts < start_time or ts > end_time:
                continue

            decay = self.config.exposure_decay_per_hop ** (current_hops + 1)
            score = decay

            if score < self.config.min_exposure_score:
                continue

            new_hops = current_hops + 1
            new_path = path + [successor]

            if successor not in exposed or exposed[successor]["score"] < score:
                exposed[successor] = {
                    "score": score,
                    "hops": new_hops,
                    "path": new_path,
                    "exposure_time": ts,
                }

            self._traverse(successor, start_time, end_time, new_hops, exposed, new_path)

    def find_exposure_paths(
        self,
        source_entity_type: str,
        source_entity_id: str,
        target_entity_type: str,
        target_entity_id: str,
    ) -> List[List[str]]:
        """Find all exposure paths between two entities."""
        if not HAS_NETWORKX or self.graph is None:
            raise RuntimeError("Graph not built.")

        source = f"{source_entity_type}:{source_entity_id}"
        target = f"{target_entity_type}:{target_entity_id}"

        try:
            paths = list(nx.all_simple_paths(self.graph, source, target, cutoff=self.config.max_hops))
            return paths
        except (nx.NetworkXNoPath, nx.NodeNotFound):
            return []

    def get_entity_risk_network(
        self, entity_type: str, entity_id: str
    ) -> Dict[str, List[str]]:
        """Get the direct risk network for an entity."""
        node = f"{entity_type}:{entity_id}"
        if not self.graph or node not in self.graph:
            return {"upstream": [], "downstream": []}

        upstream = list(self.graph.predecessors(node))
        downstream = list(self.graph.successors(node))
        return {"upstream": upstream, "downstream": downstream}

    async def async_find_exposed(
        self,
        events: List[MovementEvent],
        source_entity_type: str,
        source_entity_id: str,
        start_time: Optional[datetime] = None,
        end_time: Optional[datetime] = None,
    ) -> List[ExposureResult]:
        """
        Async wrapper for contact tracing (designed for Celery/background tasks).
        """
        self.build_graph(events)
        return self.find_exposed_entities(source_entity_type, source_entity_id, start_time, end_time)
