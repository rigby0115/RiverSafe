import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:river_safe/features/devices/presentation/widgets/device_chart_card.dart';
import 'package:river_safe/features/devices/presentation/widgets/device_location_card.dart';

class DeviceVeryDetailedScreen extends StatelessWidget {
  // El ID viene de la URL (GoRouter)
  final String? deviceId; 

  const DeviceVeryDetailedScreen({super.key, this.deviceId});

  @override
  Widget build(BuildContext context) {
    // 1. Simulación de Base de Datos
    // Obtenemos los datos específicos según el ID que llega
    final data = _getMockDataForDevice(deviceId);

    return Scaffold(
      appBar: AppBar(
        title: Text(data['name'] as String),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Widget Gráfica
            DeviceChartCard(
              spots: data['spots'] as List<FlSpot>,
            ),
            
            const SizedBox(height: 20),
            
            // Widget Localización
            DeviceLocationCard(
              coordinates: data['coordinates'] as String,
              altitude: data['altitude'] as String,
            ),
          ],
        ),
      ),
    );
  }

  // Helper para generar datos falsos coherentes con el Mapa y la Lista
  Map<String, dynamic> _getMockDataForDevice(String? id) {
    switch (id) {
      case 'A3': // EL CRÍTICO (Magueyes)
        return {
          'name': 'Dispositivo A3',
          'coordinates': '18.9566° N, 97.1683° W', // Magueyes, Pue.
          'altitude': '4 Metros',
          'spots': const [
            FlSpot(0, 1.2), FlSpot(1, 1.4), FlSpot(2, 1.8), // Subiendo
            FlSpot(3, 2.2), FlSpot(4, 2.4), // Pico Alto (Crítico)
            FlSpot(5, 2.3), FlSpot(6, 2.4), // Se mantiene alto
          ]
        };
      
      case 'A2': // PRECAUCIÓN (Atzizintla)
        return {
          'name': 'Dispositivo A2',
          'coordinates': '18.9245° N, 97.2210° W',
          'altitude': '5 Metros',
          'spots': const [
            FlSpot(0, 0.5), FlSpot(1, 0.6), FlSpot(2, 0.9), 
            FlSpot(3, 1.2), FlSpot(4, 1.5), // Subiendo a precaución
            FlSpot(5, 1.6), FlSpot(6, 1.5),
          ]
        };
      
      case 'A1': // NORMAL (Río Chiquito - El de tu imagen de referencia)
      default:
        return {
          'name': 'Dispositivo A1',
          'coordinates': '18.8475° N, 97.1020° W', // Coords de ejemplo de tu imagen
          'altitude': '5 Metros',
          'spots': const [
            FlSpot(0, 1.4), FlSpot(1, 1.6), FlSpot(2, 1.8), 
            FlSpot(3, 2.2), // Pico normal
            FlSpot(4, 1.8), FlSpot(5, 1.5), FlSpot(6, 1.2), // Bajando
          ]
        };
    }
  }
}