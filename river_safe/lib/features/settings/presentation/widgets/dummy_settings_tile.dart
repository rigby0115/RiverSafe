import 'package:flutter/material.dart';

class DummySettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;

  const DummySettingsTile({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        leading: Icon(icon, color: Colors.white),
        title: Text(
          title,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
        ),
        iconColor: Colors.white,
        collapsedIconColor: Colors.white,
        // Al no tener hijos visibles (o un contenedor vacío), 
        // solo hará la animación de la flecha
        children: const [SizedBox.shrink()], 
      ),
    );
  }
}