import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:river_safe/config/theme/app_theme.dart';
import 'package:river_safe/features/community/domain/entities/post_entity.dart';
import 'package:river_safe/features/community/presentation/widgets/post_card.dart';

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  // Cargamos los datos simulados
  final List<PostEntity> _posts = getMockPosts();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mensajes de la Comunidad"),
        centerTitle: false,
      ),
      // BOTÓN FLOTANTE (+)
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppTheme.primaryBlue,
        child: const Icon(Icons.add, color: Colors.black),
        onPressed: () async {
          // 1. Esperamos (await) a que la pantalla de crear post se cierre y nos devuelva algo
          final newPost = await context.pushNamed<PostEntity>('create-post');
          
          // 2. Si nos devolvió un post válido...
          if (newPost != null) {
            setState(() {
              // 3. Lo insertamos al inicio de la lista (index 0)
              _posts.insert(0, newPost);
            });
            
            // Opcional: Feedback visual
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Mensaje publicado exitosamente"),
                backgroundColor: Colors.green,
                duration: Duration(seconds: 2),
              ),
            );
          }
        },
      ),
      body: Column(
        children: [
          // 1. BARRA DE BÚSQUEDA
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E2C),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const TextField(
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Buscar...",
                  hintStyle: TextStyle(color: Colors.white38),
                  icon: Icon(Icons.search, color: Colors.white38),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),

          // 2. FILTROS (Chips horizontales)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _FilterChip(label: "Todos", isSelected: true),
                const SizedBox(width: 8),
                _FilterChip(label: "Respondidos", isSelected: false),
                const SizedBox(width: 8),
                _FilterChip(label: "Sin Responder", isSelected: false),
                const SizedBox(width: 8),
                _FilterChip(label: "Mis Hilos", isSelected: false),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // 3. LISTA DE POSTS
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _posts.length,
              itemBuilder: (context, index) {
                // Renderizamos la tarjeta inteligente
                return CommunityPostCard(post: _posts[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Widget simple para los botones de filtro superiores
class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;

  const _FilterChip({required this.label, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? AppTheme.primaryBlue : const Color(0xFF1E1E2C),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isSelected ? AppTheme.primaryBlue : Colors.white24),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.black : Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }
}