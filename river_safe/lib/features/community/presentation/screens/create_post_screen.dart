import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:river_safe/config/theme/app_theme.dart';
import 'package:river_safe/features/community/domain/entities/post_entity.dart';
import 'package:river_safe/features/community/presentation/widgets/post_input_field.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();

  void _submitPost() {
    final title = _titleController.text.trim();
    final content = _contentController.text.trim();

    if (title.isEmpty || content.isEmpty) {
      // Validación básica
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Por favor completa todos los campos")),
      );
      return;
    }

    // CREAMOS EL NUEVO POST (Entidad)
    final newPost = PostEntity(
      id: DateTime.now().millisecondsSinceEpoch.toString(), // ID único temporal
      authorName: 'Usuario 1', // Tu usuario
      timeAgo: 'Hace un momento',
      title: title,
      content: content,
      isMyPost: true, // Esto habilita borrar/cerrar
      likes: 0,
      dislikes: 0,
      comments: [],
    );

    // Devolvemos el post a la pantalla anterior y cerramos esta
    context.pop(newPost);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Crear Nuevo Mensaje"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // 1. INPUT TÍTULO
            PostInputField(
              hintText: "Titulo (Max. 50 Caracteres)",
              maxLength: 50,
              controller: _titleController,
            ),
            
            const SizedBox(height: 20),

            // 2. INPUT DESCRIPCIÓN
            PostInputField(
              hintText: "Describa su situación... (Max. 500 Caracteres)",
              maxLength: 500,
              maxLines: 6, // Más alto para que parezca área de texto
              controller: _contentController,
            ),

            const SizedBox(height: 30),

            // 3. BOTÓN AÑADIR IMAGEN (Simulado)
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton.icon(
                onPressed: () {
                  // Aquí iría la lógica de ImagePicker
                  ScaffoldMessenger.of(context).showSnackBar(
                     const SnackBar(content: Text("Simulación: Imagen adjuntada")),
                  );
                },
                icon: const Icon(Icons.add_photo_alternate_outlined, color: Colors.white70),
                label: const Text("Añadir Imagen", style: TextStyle(color: Colors.white)),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.white24),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  backgroundColor: const Color(0xFF1E1E2C),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 4. BOTÓN PUBLICAR
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _submitPost,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryBlue,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  elevation: 0,
                ),
                child: const Text(
                  "Publicar Mensaje",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}