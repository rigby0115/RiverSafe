import 'package:flutter/material.dart';
import 'package:river_safe/config/theme/app_theme.dart';

class ProfileAvatar extends StatelessWidget {
  final VoidCallback onEdit;

  const ProfileAvatar({super.key, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        children: [
          // 1. La Foto de Perfil
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white10, width: 2),
              image: const DecorationImage(
                // Usamos una imagen de internet o asset. 
                // Para el demo usamos una URL de placeholder o un color sólido si falla.
                image: NetworkImage('https://i.pravatar.cc/300?img=11'), 
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 2. El Botón del Lápiz (Esquina inferior derecha)
          Positioned(
            bottom: 0,
            right: 0,
            child: GestureDetector(
              onTap: onEdit,
              child: Container(
                width: 35,
                height: 35,
                decoration: const BoxDecoration(
                  color: AppTheme.primaryBlue, // Azul RiverSafe
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.edit,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}