import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MapHeader extends StatelessWidget {
  const MapHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 50,
      left: 20,
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.black54,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => context.goNamed('home'),
            ),
          ),
          const SizedBox(width: 15),
          const Text(
            "Vista del Mapa",
            style: TextStyle(
              fontSize: 20, 
              fontWeight: FontWeight.bold, 
              color: Colors.white,
              shadows: [Shadow(color: Colors.black, blurRadius: 10)],
            ),
          ),
        ],
      ),
    );
  }
}

class MapSearchButton extends StatelessWidget {
  const MapSearchButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 30,
      left: 0,
      right: 0,
      child: Center(
        child: ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.search, color: Colors.white),
          label: const Text("Buscar y Filtrar"),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2C2C2E),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          ),
        ),
      ),
    );
  }
}