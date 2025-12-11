import 'package:flutter/material.dart';

enum AlertSeverity { critical, caution, info }

class AlertEntity {
  final String id;
  final String title;
  final String deviceId; // Para navegar al detalle
  final String deviceName;
  final String location;
  final DateTime time;
  final String description;
  final AlertSeverity severity;

  AlertEntity({
    required this.id,
    required this.title,
    required this.deviceId,
    required this.deviceName,
    required this.location,
    required this.time,
    required this.description,
    required this.severity,
  });

  // Helpers visuales
  Color get color {
    switch (severity) {
      case AlertSeverity.critical: return const Color(0xFFFF5252); // Rojo
      case AlertSeverity.caution: return const Color(0xFFFFAB40); // Ambar/Naranja
      case AlertSeverity.info: return const Color(0xFF40C4FF); // Azul
    }
  }

  String get label {
    switch (severity) {
      case AlertSeverity.critical: return "CRITICO";
      case AlertSeverity.caution: return "PRECAUCIÓN";
      case AlertSeverity.info: return "INFO";
    }
  }
}