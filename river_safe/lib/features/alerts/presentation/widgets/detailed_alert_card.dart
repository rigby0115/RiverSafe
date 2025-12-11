import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:river_safe/config/theme/app_theme.dart';
import 'package:river_safe/features/alerts/domain/entities/alert_entity.dart';
import 'package:intl/intl.dart'; // Asegúrate de tener intl en pubspec o usa un formateo simple

class DetailedAlertCard extends StatelessWidget {
  final AlertEntity alert;

  const DetailedAlertCard({super.key, required this.alert});

  @override
  Widget build(BuildContext context) {
    // Formateador de fecha simple (puedes ajustar el formato)
    final timeString = "${alert.time.year}-${alert.time.month}-${alert.time.day} ${alert.time.hour}:${alert.time.minute}";

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E2C), // Fondo tarjeta oscuro
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. HEADER: Título y Badge
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  alert.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: alert.color,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  alert.label,
                  style: const TextStyle(
                    color: Colors.black, // Texto negro para contraste
                    fontWeight: FontWeight.bold,
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 15),

          // 2. DETALLES (Iconos y Texto)
          _buildIconRow(Icons.computer, alert.deviceName),
          const SizedBox(height: 8),
          _buildIconRow(Icons.location_on_outlined, alert.location),
          const SizedBox(height: 8),
          _buildIconRow(Icons.access_time, "Hora: $timeString"),

          const SizedBox(height: 15),

          // 3. DESCRIPCIÓN
          Text(
            alert.description,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
              height: 1.4, // Interlineado para legibilidad
            ),
          ),

          const SizedBox(height: 20),
          const Divider(color: Colors.white10),
          const SizedBox(height: 10),

          // 4. BOTONES DE ACCIÓN
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Botón Ver Dispositivo
              GestureDetector(
                onTap: () {
                   // Navegamos al detalle del dispositivo específico
                   context.pushNamed('device-detail', pathParameters: {'deviceId': alert.deviceId});
                },
                child: Row(
                  children: const [
                    Text("Ver Dispositivo", style: TextStyle(color: AppTheme.primaryBlue, fontWeight: FontWeight.bold)),
                    Icon(Icons.chevron_right, color: AppTheme.primaryBlue, size: 20),
                  ],
                ),
              ),
              
              // Botón Ver en el Mapa
              GestureDetector(
                onTap: () {
                   // Navegamos al mapa general
                   context.goNamed('map');
                },
                child: Row(
                  children: const [
                    Text("Ver en el Mapa", style: TextStyle(color: AppTheme.primaryBlue, fontWeight: FontWeight.bold)),
                    Icon(Icons.chevron_right, color: AppTheme.primaryBlue, size: 20),
                  ],
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildIconRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.white54, size: 18),
        const SizedBox(width: 10),
        Text(text, style: const TextStyle(color: Colors.white70, fontSize: 14)),
      ],
    );
  }
}