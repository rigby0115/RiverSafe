import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:river_safe/config/theme/router/app_router.dart';
import 'package:river_safe/config/theme/app_theme.dart';

void main() {
  // Aseguramos que los widgets estén inicializados antes de correr la app
  WidgetsFlutterBinding.ensureInitialized();

  // ProviderScope es OBLIGATORIO para que Riverpod funcione.
  // Es el contenedor donde vive el estado de toda tu app.
  runApp(
    const ProviderScope(
      child: MainApp(),
    ),
  );
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    
    // Usamos MaterialApp.router en lugar de MaterialApp normal
    // para conectar GoRouter.
    return MaterialApp.router(
      title: 'RiverSafe',
      debugShowCheckedModeBanner: false,
      
      // 1. Conectamos el Router
      routerConfig: appRouter,
      
      // 2. Conectamos el Tema (Modo Oscuro / Azul Eléctrico)
      theme: AppTheme.darkTheme,
    );
  }
}