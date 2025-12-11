import 'package:flutter/material.dart';

enum DeviceStatus { normal, caution, critical }

class DeviceEntity {
  final String id;
  final String name;
  final String location;
  final String waterLevelStatus; // "Estable", "Riesgosa", "Critica"
  final DeviceStatus status;

  DeviceEntity({
    required this.id,
    required this.name,
    required this.location,
    required this.waterLevelStatus,
    required this.status,
  });

  // Helper para obtener el color según el estado (útil para la UI)
  Color get statusColor {
    switch (status) {
      case DeviceStatus.normal: return const Color(0xFF00E676); // Verde brillante
      case DeviceStatus.caution: return const Color(0xFFFFAB40); // Naranja
      case DeviceStatus.critical: return const Color(0xFFFF5252); // Rojo
    }
  }

  String get statusLabel {
    switch (status) {
      case DeviceStatus.normal: return "Normal";
      case DeviceStatus.caution: return "Precaución";
      case DeviceStatus.critical: return "Critico";
    }
  }
}