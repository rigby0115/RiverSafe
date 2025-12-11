import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AlertCard extends StatelessWidget {
  final String title;
  final String time;
  final String tagLabel;
  final Color tagColor;
  final VoidCallback? onTap; // Para poder decidir qué hace al clickear

  const AlertCard({
    super.key,
    required this.title,
    required this.time,
    required this.tagLabel,
    required this.tagColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // Si no pasamos una función onTap específica, por defecto irá a la pantalla 'alerts'
      onTap: onTap ?? () => context.goNamed('alerts'),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12), // Margen inferior para que no se peguen
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white, 
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      const Icon(Icons.access_time, size: 14, color: Colors.white54),
                      const SizedBox(width: 5),
                      Text(time, style: const TextStyle(color: Colors.white54, fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ),
            // Tag (Badge)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: tagColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                tagLabel,
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 10,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}