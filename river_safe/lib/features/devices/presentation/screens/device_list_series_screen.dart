import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:river_safe/features/devices/domain/entities/device_series.dart';
import 'package:river_safe/features/devices/presentation/widgets/device_series_card.dart';

class DeviceListSeriesScreen extends StatelessWidget {
  const DeviceListSeriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Datos simulados
    final categories = [
      DeviceSeries(id: 'A', title: 'Dispositivos Serie A', locationDescription: 'Rio Chiquito, Veracruz - Puebla'),
      DeviceSeries(id: 'B', title: 'Dispositivos Serie B', locationDescription: 'Rio Papaloapan, Oaxaca - Puebla - Veracruz'),
      DeviceSeries(id: 'C', title: 'Dispositivos Serie C', locationDescription: 'Rio Pánuco, Veracruz - Tamaulipas'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Lista de Dispositivos")),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return DeviceSeriesCard(
            category: category,
            onTap: () {
              // Navegamos a la lista específica pasando el ID de la categoría
              context.pushNamed('device-list', pathParameters: {'categoryId': category.id});
            },
          );
        },
      ),
    );
  }
}