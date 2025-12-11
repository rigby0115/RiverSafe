import 'package:flutter/material.dart';
import 'package:river_safe/config/theme/app_theme.dart';
import 'package:river_safe/features/devices/domain/entities/device_entity.dart';

class DeviceListItem extends StatelessWidget {
  final DeviceEntity device;
  final VoidCallback onTap;

  const DeviceListItem({
    super.key,
    required this.device,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E2C),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cabecera: Nombre + Badge Estado
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  device.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                _StatusBadge(status: device.status, label: device.statusLabel, color: device.statusColor),
              ],
            ),
            const SizedBox(height: 12),
            
            // Ubicación
            Row(
              children: [
                const Icon(Icons.location_on_outlined, color: Colors.white70, size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    device.location,
                    style: const TextStyle(color: Colors.white70, fontSize: 14),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Nivel del agua
            Row(
              children: [
                const Icon(Icons.water, color: Colors.white70, size: 18),
                const SizedBox(width: 8),
                RichText(
                  text: TextSpan(
                    style: const TextStyle(fontSize: 14, color: Colors.white70),
                    children: [
                      const TextSpan(text: "Altura del agua: "),
                      TextSpan(
                        text: device.waterLevelStatus,
                        style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
            
            // Link Ver Detalles
            const Align(
              alignment: Alignment.centerRight,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Ver Detalles",
                    style: TextStyle(
                      color: AppTheme.primaryBlue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: 5),
                  Icon(Icons.arrow_forward, color: AppTheme.primaryBlue, size: 16),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

// Widget privado pequeño para el badge (solo se usa aquí por ahora)
class _StatusBadge extends StatelessWidget {
  final DeviceStatus status;
  final String label;
  final Color color;

  const _StatusBadge({required this.status, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.black, // Texto negro para contraste en colores brillantes
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }
}