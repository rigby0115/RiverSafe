import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:river_safe/config/theme/app_theme.dart';

// Imports de tus nuevos Widgets
import 'package:river_safe/features/dashboard/presentation/widgets/home_header.dart';
import 'package:river_safe/features/dashboard/presentation/widgets/water_level_chart.dart';
// Importamos el AlertCard desde la feature de Alerts (¡Modularidad!)
import 'package:river_safe/features/alerts/presentation/widgets/alert_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Cabecera Refactorizada
              const HomeHeader(),
              const SizedBox(height: 20),

              // 2. Tarjeta de Estatus (Podemos dejar esta aquí si es muy pequeña o extraerla también)
              _buildStatusCard(), 
              const SizedBox(height: 20),

              // 3. Gráfica Refactorizada
              const WaterLevelChartCard(),
              const SizedBox(height: 20),

              // 4. Previsualización Mapa (Podemos dejar métodos privados para cosas muy simples)
              _buildMapPreview(context),
              const SizedBox(height: 25),

              // 5. Alertas Recientes
              const Text(
                "Alertas Recientes",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 15),
              
              // Aquí usamos el widget reutilizable que creamos en el paso 1
              const AlertCard(
                title: "Evacuación en Magueyes",
                time: "hace 2 horas",
                tagLabel: "Critico",
                tagColor: Color(0xFFFF5252),
                // Nota: No necesito poner onTap aquí porque el widget por defecto ya navega a 'alerts'
              ),
              
              const AlertCard(
                title: "Precaucion Nivel de Agua alto",
                time: "hace 5 horas",
                tagLabel: "Precaución",
                tagColor: Color(0xFFFFAB40),
              ),

              const SizedBox(height: 40), 
            ],
          ),
        ),
      ),
    );
  }

  // A veces, para widgets muy pequeños que NO se van a reusar, 
  // un método privado ("Helper Method") es aceptable para no llenar de archivos el proyecto.
  Widget _buildStatusCard() {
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
        children: const [
          Text(
            "Estatus Normal",
            style: TextStyle(color: AppTheme.primaryBlue, fontWeight: FontWeight.bold, fontSize: 18),
          ),
          SizedBox(height: 10),
          Text(
            "Todos los dispositivos de monitoreo funcionan con normalidad, no ha habido ninguna alerta critica cerca de tu zona.",
            style: TextStyle(color: Colors.white70, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildMapPreview(BuildContext context) {
    return Container(
      height: 180,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Stack(
        children: [
          Center(child: Icon(Icons.map, size: 100, color: Colors.white.withOpacity(0.1))),
          Center(
            child: ElevatedButton.icon(
              onPressed: () => context.goNamed('map'),
              icon: const Icon(Icons.map_outlined, color: Colors.black),
              label: const Text("Ver Mapa"),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryBlue,
                foregroundColor: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}