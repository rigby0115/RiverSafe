import 'package:flutter/material.dart'; // Importante para usar el GlobalKey
import 'package:go_router/go_router.dart';
import 'package:river_safe/core/widgets/main_layout.dart'; // Importa tu nuevo layout

// Features Imports
import 'package:river_safe/features/auth/presentation/screens/login_screen.dart';
import 'package:river_safe/features/auth/presentation/screens/signup_screen.dart';
import 'package:river_safe/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:river_safe/features/dashboard/presentation/screens/home_screen.dart';
import 'package:river_safe/features/dashboard/presentation/screens/map_screen.dart';
import 'package:river_safe/features/devices/presentation/screens/device_list_series_screen.dart';
import 'package:river_safe/features/devices/presentation/screens/device_detail_screen.dart';
import 'package:river_safe/features/alerts/presentation/screens/alerts_screen.dart';
import 'package:river_safe/features/community/presentation/screens/community_screen.dart';
import 'package:river_safe/features/community/presentation/screens/create_post_screen.dart';
import 'package:river_safe/features/devices/presentation/screens/device_very_detailed_screen.dart';
import 'package:river_safe/features/profile/presentation/screens/profile_screen.dart';
import 'package:river_safe/features/settings/presentation/screens/settings_screen.dart';


// Clave para manejar el estado del navegador principal
final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();
// Clave para manejar el estado del navegador anidado (el de la barra inferior)
final GlobalKey<NavigatorState> _shellNavigatorKey = GlobalKey<NavigatorState>();

final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/',

  routes: [
    // --- AUTENTICACIÓN (Fuera del Shell, sin barra de navegación) ---
    GoRoute(
      path: '/',
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/signup',
      name: 'signup',
      builder: (context, state) => const SignupScreen(),
    ),
    GoRoute(
      path: '/forgot-password',
      name: 'forgot-password',
      builder: (context, state) => const ForgotPasswordScreen(),
    ),

    // --- SHELL ROUTE (Pantallas CON barra de navegación) ---
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) {
        return MainLayout(child: child);
      },
      routes: [
        GoRoute(
          path: '/home',
          name: 'home',
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: '/map',
          name: 'map',
          builder: (context, state) => const MapScreen(),
        ),
        GoRoute(
          path: '/devices',
          name: 'devices',
          builder: (context, state) => const DeviceListSeriesScreen(),
          routes: [
            // 1. RUTA DE LISTA (La dejamos igual)
            GoRoute(
              path: 'list/:categoryId',
              name: 'device-list',
              builder: (context, state) {
                final categoryId = state.pathParameters['categoryId']!;
                return DeviceDetailScreen(categoryId: categoryId);
              },
            ),
            
            // 2. RUTA DE DETALLE (¡LA MOVEMOS AQUÍ!)
            // Ahora es hermana de 'list', no hija.
            // URL resultante: /devices/detail/A1
            GoRoute(
              path: 'detail/:deviceId', 
              name: 'device-detail',
              parentNavigatorKey: _rootNavigatorKey, // Opcional: Si quieres que tape la barra de navegación
              builder: (context, state) {
                 final deviceId = state.pathParameters['deviceId'];
                 return DeviceVeryDetailedScreen(deviceId: deviceId); 
              }
            ),
          ],
        ),
        GoRoute(
          path: '/alerts',
          name: 'alerts',
          builder: (context, state) => const AlertsScreen(),
        ),
        GoRoute(
          path: '/community',
          name: 'community',
          builder: (context, state) => const CommunityScreen(),
        ),
      ],
    ),

    // --- OTRAS PANTALLAS (Fuera del Shell o superpuestas) ---
    // Create Post (Queremos que oculte la barra de navegación? 
    // Usualmente sí, así que usamos parentNavigatorKey: _rootNavigatorKey)
    GoRoute(
      path: '/create-post',
      name: 'create-post',
      parentNavigatorKey: _rootNavigatorKey, 
      builder: (context, state) => const CreatePostScreen(),
    ),

    GoRoute(
      path: '/settings',
      name: 'settings',
      parentNavigatorKey: _rootNavigatorKey, // Oculta la barra inferior
      builder: (context, state) => const SettingsScreen(),
    ),
    GoRoute(
      path: '/profile',
      name: 'profile',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const ProfileScreen(),
    ),
  ],
);