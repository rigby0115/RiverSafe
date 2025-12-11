import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:river_safe/core/constants/app_assets.dart';
import 'package:river_safe/core/widgets/custom_input_field.dart';
import 'package:river_safe/core/widgets/primary_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // SafeArea evita que el diseño se meta bajo la barra de estado del celular
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              
             Center(
                child: Image.asset(
                  AppAssets.logo, // Usamos la constante, no el string directo
                  height: 150,    // Ajusta el tamaño según tu imagen
                  fit: BoxFit.contain, // Asegura que se vea completo
                ),
              ),
              
              const SizedBox(height: 60),

              // 2. FORMULARIO
              const CustomInputField(
                label: 'Correo Electronico',
                hintText: 'nombre@ejemplo.com',
                keyboardType: TextInputType.emailAddress,
              ),
              
              const SizedBox(height: 20),
              
              const CustomInputField(
                label: 'Contraseña',
                hintText: 'Escribe tu contraseña',
                isPassword: true,
              ),
              
              const SizedBox(height: 40),

              // 3. BOTÓN INGRESAR
              PrimaryButton(
                text: 'Ingresar',
                onPressed: () {
                  // Navegación directa al Home (reemplaza la pantalla actual)
                  context.goNamed('home');
                },
              ),
              
              const SizedBox(height: 30),

              // 4. LINKS SECUNDARIOS
              TextButton(
                onPressed: () {
                  context.pushNamed('forgot-password');
                },
                child: const Text(
                  '¿Olvidaste tu contraseña?',
                  style: TextStyle(
                    color: Color(0xFF40C4FF), // Azul Link
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              
              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    '¿Aun no tienes una cuenta? ',
                    style: TextStyle(color: Colors.white70),
                  ),
                  GestureDetector(
                    onTap: () {
                      context.pushNamed('signup');
                    },
                    child: const Text(
                      'Registrate aqui',
                      style: TextStyle(
                        color: Color(0xFF40C4FF),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}