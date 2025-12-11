import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:river_safe/config/theme/app_theme.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => context.pushNamed('profile'),
          child: CircleAvatar(
            radius: 22,
            backgroundColor: AppTheme.primaryBlue,
            child: const Icon(Icons.person, color: Colors.white),
          ),
        ),
        const SizedBox(width: 15),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text("Hola,", style: TextStyle(color: Colors.white70, fontSize: 12)),
            Text("Usuario 1", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
        const Spacer(),
        IconButton(
          onPressed: () => context.pushNamed('settings'),
          icon: const Icon(Icons.settings_outlined, color: Colors.white, size: 28),
        ),
      ],
    );
  }
}