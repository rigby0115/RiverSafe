import 'package:flutter/material.dart';
import 'package:river_safe/features/alerts/domain/entities/alert_entity.dart';
import 'package:river_safe/features/alerts/presentation/widgets/detailed_alert_card.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // DATOS DE EJEMPLO (Mock Data) coherentes con tu diseño y mapa
    final List<AlertEntity> alerts = [
      AlertEntity(
        id: '1',
        title: 'Evacuación en Magueyes',
        deviceId: 'A3', // Coincide con el mapa (Crítico)
        deviceName: 'Dispositivo A3',
        location: 'Magueyes, Puebla',
        time: DateTime.now().subtract(const Duration(hours: 2)),
        description: 'El rio ha subido a niveles peligrosos por las fuertes lluvias, se recomienda evacuar de inmediato. Mantenganse informados por las autoridades.',
        severity: AlertSeverity.critical,
      ),
      AlertEntity(
        id: '2',
        title: 'Precauciones en Chichipica',
        deviceId: 'A2', // Coincide con el mapa (Precaución)
        deviceName: 'Dispositivo A2',
        location: 'Chichipica, Atzizintla, Puebla',
        time: DateTime.now().subtract(const Duration(hours: 5)),
        description: 'Debido al aumento en el rio en Magueyes deben tomar sus precauciones. Mantenganse atentos a cualquier aviso de las autoridades.',
        severity: AlertSeverity.caution,
      ),
      AlertEntity(
        id: '3',
        title: 'Precauciones en El Infiernillo',
        deviceId: 'A1', // Coincide con la lista (Normal/Precaución según contexto)
        deviceName: 'Dispositivo A1',
        location: 'El Infiernillo, Maltrata, Ver.',
        time: DateTime.now().subtract(const Duration(hours: 12)),
        description: 'Se ha detectado un ligero aumento en el caudal. No representa riesgo inmediato pero se recomienda monitoreo.',
        severity: AlertSeverity.caution,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Alertas"),
        centerTitle: false, // Alineado a la izquierda como en el diseño (iOS style back button pushes title)
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: alerts.length,
        itemBuilder: (context, index) {
          return DetailedAlertCard(alert: alerts[index]);
        },
      ),
    );
  }
}