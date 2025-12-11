import 'package:flutter/material.dart';
import 'package:river_safe/config/theme/app_theme.dart';
import 'package:river_safe/features/profile/presentation/widgets/profile_avatar.dart';
import 'package:river_safe/features/profile/presentation/widgets/profile_info_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Perfil"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: Column(
          children: [
            // 1. AVATAR CON LÁPIZ
            ProfileAvatar(
              onEdit: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Simulación: Abrir galería")),
                );
              },
            ),

            const SizedBox(height: 20),

            // 2. NOMBRE + BOTÓN CAMBIAR (Petición especial)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Usuario 1",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                ),
                const SizedBox(width: 10),
                // Botón discreto para cambiar nombre
                GestureDetector(
                  onTap: () {
                    // Lógica para cambiar nombre
                  },
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppTheme.primaryBlue),
                      borderRadius: BorderRadius.circular(4)
                    ),
                    child: const Icon(Icons.edit, color: AppTheme.primaryBlue, size: 14),
                  ),
                )
              ],
            ),

            const SizedBox(height: 40),

            // 3. TARJETA DE DETALLES
            ProfileInfoCard(
              email: "j****@ejemplo.com", // Censurado según diseño
              password: "••••••••",       // Censurado según diseño
              onChangeEmail: () {
                 ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Cambiar Correo")));
              },
              onChangePassword: () {
                 ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Cambiar Contraseña")));
              },
            ),
          ],
        ),
      ),
    );
  }
}