import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainLayout extends StatelessWidget {
  final Widget child;

  const MainLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // El "child" es la pantalla actual (Home, Mapa, etc.)
      body: child,
      
      // La barra de navegación
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, // Necesario para más de 3 items
        backgroundColor: const Color(0xFF1E1E1E), // Color de superficie oscura
        selectedItemColor: const Color(0xFF40C4FF), // Azul Eléctrico (Activo)
        unselectedItemColor: Colors.white60, // Blanco grisáceo (Inactivo)
        selectedFontSize: 12,
        unselectedFontSize: 12,
        elevation: 0,
        
        // Calculamos el índice basado en la ruta actual para iluminar el correcto
        currentIndex: _calculateSelectedIndex(context),
        
        onTap: (index) => _onItemTapped(index, context),
        
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.map_outlined),
            activeIcon: Icon(Icons.map),
            label: 'Mapa',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: 'Dispositivos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.error_outline),
            activeIcon: Icon(Icons.error),
            label: 'Alertas',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.forum_outlined),
            activeIcon: Icon(Icons.forum),
            label: 'Comunidad',
          ),
        ],
      ),
    );
  }

  // Lógica para saber qué botón iluminar según la URL
  int _calculateSelectedIndex(BuildContext context) {
    final String location = GoRouterState.of(context).uri.toString();
    
    if (location.startsWith('/home')) return 0;
    if (location.startsWith('/map')) return 1;
    if (location.startsWith('/devices')) return 2;
    if (location.startsWith('/alerts')) return 3;
    if (location.startsWith('/community')) return 4;
    return 0;
  }

  // Lógica de navegación al pulsar
  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.goNamed('home');
        break;
      case 1:
        context.goNamed('map');
        break;
      case 2:
        context.goNamed('devices');
        break;
      case 3:
        context.goNamed('alerts');
        break;
      case 4:
        context.goNamed('community');
        break;
    }
  }
}