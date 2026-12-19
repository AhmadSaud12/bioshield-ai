import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:bioshield_ai/core/theme/theme.dart';

class FullscreenMapScreen extends StatelessWidget {
  const FullscreenMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text('Farm Map'),
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: FlutterMap(
        options: MapOptions(
          initialCenter: const LatLng(20.5937, 78.9629),
          initialZoom: 5.0,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.bioshield_ai',
          ),
          MarkerLayer(
            markers: [
              Marker(
                width: 40,
                height: 40,
                point: const LatLng(20.5937, 78.9629),
                child: Icon(Icons.location_on, color: AppColors.alert, size: 36),
              ),
              Marker(
                width: 40,
                height: 40,
                point: const LatLng(21.1458, 79.0882),
                child: Icon(Icons.location_on, color: AppColors.warning, size: 36),
              ),
              Marker(
                width: 40,
                height: 40,
                point: const LatLng(19.0760, 72.8777),
                child: Icon(Icons.location_on, color: AppColors.success, size: 36),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
