import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:river_safe/features/devices/domain/entities/device_entity.dart';
import 'package:river_safe/features/devices/presentation/widgets/device_list_item.dart';

class DeviceDetailScreen extends StatelessWidget {
  final String categoryId; // Recibimos qué serie estamos viendo

  const DeviceDetailScreen({super.key, required this.categoryId});

  @override
  Widget build(BuildContext context) {
    // Datos simulados (En una app real, filtrarías por categoryId)
    final devices = [
      DeviceEntity(
        id: 'A1', name: 'Dispositivo A1', location: 'El Infiernillo, Maltrata, Ver.',
        waterLevelStatus: 'Estable', status: DeviceStatus.normal
      ),
      DeviceEntity(
        id: 'A2', name: 'Dispositivo A2', location: 'Chichipica, Atzizintla, Puebla',
        waterLevelStatus: 'Riesgosa', status: DeviceStatus.caution
      ),
      DeviceEntity(
        id: 'A3', name: 'Dispositivo A3', location: 'Magueyes, Puebla',
        waterLevelStatus: 'Critica', status: DeviceStatus.critical
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: Text("Dispositivos Serie $categoryId")),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: devices.length,
        itemBuilder: (context, index) {
          final device = devices[index];
          return DeviceListItem(
            device: device,
            onTap: () {
              // Navegamos al detalle final
              context.pushNamed('device-detail', pathParameters: {'deviceId': device.id});
            },
          );
        },
      ),
    );
  }
}