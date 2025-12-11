import 'package:flutter/material.dart';
import 'package:river_safe/config/theme/app_theme.dart';

class MapPin extends StatelessWidget {
  final bool isAlert;
  final VoidCallback onTap;

  const MapPin({
    super.key,
    required this.isAlert,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.location_on,
            color: isAlert ? const Color(0xFFEF5350) : AppTheme.primaryBlue,
            size: 40,
          ),
          // Punto blanco central
          Container(
            width: 10,
            height: 10,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }
}