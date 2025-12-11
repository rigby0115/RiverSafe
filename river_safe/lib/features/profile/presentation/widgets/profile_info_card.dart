import 'package:flutter/material.dart';
import 'package:river_safe/config/theme/app_theme.dart';

class ProfileInfoCard extends StatelessWidget {
  final String email;
  final String password;
  final VoidCallback onChangeEmail;
  final VoidCallback onChangePassword;

  const ProfileInfoCard({
    super.key,
    required this.email,
    required this.password,
    required this.onChangeEmail,
    required this.onChangePassword,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E2C), // Fondo oscuro tarjeta
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Detalles Personales",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 20),

          // Fila Correo
          _buildDetailRow("Correo", email, onChangeEmail),
          
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 15),
            child: Divider(color: Colors.white10),
          ),

          // Fila Contraseña
          _buildDetailRow("Contraseña", password, onChangePassword),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, VoidCallback onTap) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center, // Alineación vertical
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(color: Colors.white54, fontSize: 12)),
            const SizedBox(height: 5),
            Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500, fontSize: 15)),
          ],
        ),
        GestureDetector(
          onTap: onTap,
          child: const Text(
            "Cambiar",
            style: TextStyle(
              color: AppTheme.primaryBlue,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        )
      ],
    );
  }
}