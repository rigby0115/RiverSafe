import 'package:flutter/material.dart';

class DeviceLocationCard extends StatelessWidget {
  final String coordinates;
  final String altitude;

  const DeviceLocationCard({
    super.key,
    required this.coordinates,
    required this.altitude,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E2C),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Localización",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 20),
          
          // Coordenadas
          Row(
            children: [
              const Icon(Icons.location_on_outlined, color: Colors.white70, size: 24),
              const SizedBox(width: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Coordenadas GPS", style: TextStyle(color: Colors.white54, fontSize: 12)),
                  const SizedBox(height: 4),
                  Text(coordinates, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                ],
              ),
            ],
          ),
          
          const SizedBox(height: 20),
          
          // Altura
          Row(
            children: [
              const Icon(Icons.height, color: Colors.white70, size: 24),
              const SizedBox(width: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Altura del Dispositivo", style: TextStyle(color: Colors.white54, fontSize: 12)),
                  const SizedBox(height: 4),
                  Text(altitude, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}