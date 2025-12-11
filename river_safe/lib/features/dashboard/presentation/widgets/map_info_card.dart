import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:river_safe/config/theme/app_theme.dart';
import 'package:river_safe/features/dashboard/domain/entities/device_marker.dart';

class MapInfoCard extends StatelessWidget {
  final DeviceMarker device;
  final VoidCallback onClose;

  const MapInfoCard({
    super.key,
    required this.device,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E2C),
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.black54, blurRadius: 10, offset: Offset(0, 4))],
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "${device.name} - ${device.locationName.split(',')[0]}",
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
              ),
              GestureDetector(
                onTap: onClose,
                child: const Icon(Icons.close, color: Colors.white54, size: 20),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Tag de Alerta
          if (device.isAlert)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFEF5350),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                "Alerta Detectada",
                style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
              ),
            ),
          
          const SizedBox(height: 10),
          Text(device.locationName, style: const TextStyle(color: Colors.white70, fontSize: 13)),
          const SizedBox(height: 15),

          // Botón Ver Detalles
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                context.pushNamed('device-detail', pathParameters: {'deviceId': device.id});
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryBlue,
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text("Ver Detalles", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}