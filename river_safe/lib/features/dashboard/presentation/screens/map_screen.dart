import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:river_safe/features/dashboard/domain/entities/device_marker.dart';

// Imports de tus widgets fragmentados
import 'package:river_safe/features/dashboard/presentation/widgets/map_pin.dart';
import 'package:river_safe/features/dashboard/presentation/widgets/map_info_card.dart';
import 'package:river_safe/features/dashboard/presentation/widgets/map_overlays.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final MapController _mapController = MapController();
  DeviceMarker? _selectedDevice;

  // Datos Ficticios (Idealmente esto vendría de un Provider/Riverpod)
  final List<DeviceMarker> _devices = [
    DeviceMarker(
      id: 'A3', name: 'Dispositivo A3', locationName: 'Magueyes, Puebla',
      position: const LatLng(18.9566, -97.1683), isAlert: true,
    ),
    DeviceMarker(
      id: 'A2', name: 'Dispositivo A2', locationName: 'Atzizintla, Puebla',
      position: const LatLng(18.9245, -97.2210), isAlert: false,
    ),
    DeviceMarker(
      id: 'A1', name: 'Dispositivo A1', locationName: 'Río Chiquito, Veracruz',
      position: const LatLng(18.8475, -97.1020), isAlert: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. EL MAPA BASE
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: const LatLng(18.9000, -97.1500),
              initialZoom: 11.0,
              onTap: (_, __) => setState(() => _selectedDevice = null), // Cerrar al tocar fuera
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}',
                userAgentPackageName: 'com.riversafe.app',
              ),
              TileLayer(
                urlTemplate: 'https://{s}.basemaps.cartocdn.com/dark_only_labels/{z}/{x}/{y}.png',
                subdomains: const ['a', 'b', 'c', 'd'],
                backgroundColor: Colors.black45,
              ),
              MarkerLayer(
                markers: _devices.map((device) {
                  return Marker(
                    point: device.position,
                    width: 40,
                    height: 40,
                    child: MapPin(
                      isAlert: device.isAlert,
                      onTap: () => setState(() => _selectedDevice = device),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),

          // 2. ELEMENTOS FLOTANTES
          const MapHeader(),
          
          // 3. TARJETA DE INFORMACIÓN (CONDICIONAL)
          if (_selectedDevice != null)
            Positioned(
              left: 20,
              right: 20,
              top: 150,
              child: MapInfoCard(
                device: _selectedDevice!,
                onClose: () => setState(() => _selectedDevice = null),
              ),
            ),
            
          // 4. BOTÓN DE BÚSQUEDA
          const MapSearchButton(),
        ],
      ),
    );
  }
}