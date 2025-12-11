import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:river_safe/core/constants/app_assets.dart';
import 'package:river_safe/core/widgets/custom_input_field.dart';
import 'package:river_safe/core/widgets/primary_button.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            children: [
              // 1. LOGO Y TÍTULO
              const SizedBox(height: 10),
              Image.asset(
                AppAssets.logo,
                height: 100,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 20),
              const Text(
                'Crea tu cuenta\nde RiverSafe',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  height: 1.2, // Altura de línea para que se vea bien el texto en 2 líneas
                ),
              ),

              const SizedBox(height: 30),

              // 2. SELECTOR DE FOTO DE PERFIL (Visual)
              // Creamos un widget local aquí para no ensuciar, o podríamos extraerlo si se usa mucho
              Column(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2C2C2E), // Gris un poco más claro que el fondo
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white24),
                    ),
                    child: const Icon(
                      Icons.camera_alt_outlined,
                      color: Color(0xFF40C4FF), // Azul RiverSafe
                      size: 30,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Añade una foto de perfil (opcional)',
                    style: TextStyle(color: Colors.white60, fontSize: 12),
                  )
                ],
              ),

              const SizedBox(height: 30),

              // 3. CAMPOS DE TEXTO
              // Gracias a tus widgets reutilizables, esto es muy limpio:
              const CustomInputField(
                label: 'Nombre',
                hintText: 'Juan',
              ),
              const SizedBox(height: 15),
              
              const CustomInputField(
                label: 'Apellido',
                hintText: 'Lopez',
              ),
              const SizedBox(height: 15),
              
              const CustomInputField(
                label: 'Correo Electronico',
                hintText: 'juan.lopez@ejemplo.com',
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 15),
              
              const CustomInputField(
                label: 'Contraseña',
                hintText: '••••••••',
                isPassword: true,
              ),

              const SizedBox(height: 40),

              // 4. BOTÓN DE ACCIÓN
              PrimaryButton(
                text: 'Crear Cuenta',
                onPressed: () {
                  // Al crear cuenta, iniciamos sesión y vamos al Home
                  context.goNamed('home');
                },
              ),

              const SizedBox(height: 20),

              // 5. BOTÓN REGRESAR
              TextButton(
                onPressed: () {
                  // context.pop() nos devuelve a la pantalla anterior (Login)
                  // Esto elimina la pantalla actual de la pila de navegación
                  context.pop();
                },
                child: const Text(
                  'Regresar',
                  style: TextStyle(
                    color: Color(0xFF40C4FF),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              
              const SizedBox(height: 20), // Espacio extra al final para scroll
            ],
          ),
        ),
      ),
    );
  }
}