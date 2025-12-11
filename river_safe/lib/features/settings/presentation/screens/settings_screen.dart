import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:river_safe/config/theme/app_theme.dart';
import 'package:river_safe/features/settings/presentation/widgets/settings_group_tile.dart';
import 'package:river_safe/features/settings/presentation/widgets/dummy_settings_tile.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _isDarkMode = true; // Estado local del switch

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Configuración"),
      ),
      body: ListView(
        children: [
          // 1. GRUPO: AJUSTES GENERALES (Se expande y muestra opciones reales)
          SettingsGroupTile(
            icon: Icons.settings_outlined,
            title: "Ajustes Generales",
            initiallyExpanded: true, // Para que se vea abierto como en el diseño
            children: [
              
              // A) Opción Perfil (Navegación real)
              ListTile(
                contentPadding: const EdgeInsets.only(left: 16, right: 24),
                title: const Text("Perfil", style: TextStyle(color: Colors.white)),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.white54),
                onTap: () {
                  context.pushNamed('profile');
                },
              ),

              // B) Opción Modo Oscuro (Switch funcional visualmente)
              ListTile(
                contentPadding: const EdgeInsets.only(left: 16, right: 24),
                title: const Text("Modo oscuro", style: TextStyle(color: Colors.white)),
                trailing: Switch(
                  value: _isDarkMode,
                  activeColor: AppTheme.primaryBlue,
                  activeTrackColor: AppTheme.primaryBlue.withOpacity(0.4),
                  onChanged: (value) {
                    if (value == false) {
                      // Si intenta apagarlo, mostramos el aviso
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Modo claro en construcción 🚧"),
                          duration: Duration(seconds: 1),
                        ),
                      );
                    } else {
                      setState(() => _isDarkMode = true);
                    }
                  },
                ),
              ),

              // C) Administrar Permisos (Solo gira flecha)
              // Usamos el ExpansionTile "Dummy" pero anidado aquí dentro
              
              Theme( 
                 data: ThemeData(dividerColor: Colors.transparent), 
                 child: ExpansionTile(
                  title: const Text("Administrar Permisos", style: TextStyle(color: Colors.white)), 
                  trailing: const Icon(Icons.keyboard_arrow_down, color: Colors.white54), 
                  children: const [SizedBox.shrink()], 
                 ),
              ),
            ],
          ),

          const Divider(color: Colors.white10),

          // 2. OPCIONES SUELTAS (Solo giran flecha)
          const DummySettingsTile(
            icon: Icons.headset_mic_outlined,
            title: "Soporte",
          ),
          
          const Divider(color: Colors.white10),

          const DummySettingsTile(
            icon: Icons.build_outlined, // Icono de llave inglesa/herramienta
            title: "Recuperación de Cuenta",
          ),

          const Divider(color: Colors.white10),

          const DummySettingsTile(
            icon: Icons.chat_bubble_outline,
            title: "Preguntas Frecuentes",
          ),
        ],
      ),
    );
  }
}