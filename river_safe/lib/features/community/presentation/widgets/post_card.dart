import 'package:flutter/material.dart';
import 'package:river_safe/config/theme/app_theme.dart';
import 'package:river_safe/features/community/domain/entities/post_entity.dart';

class CommunityPostCard extends StatefulWidget {
  final PostEntity post;

  const CommunityPostCard({super.key, required this.post});

  @override
  State<CommunityPostCard> createState() => _CommunityPostCardState();
}

class _CommunityPostCardState extends State<CommunityPostCard> {
  // Estados locales para la interactividad inmediata
  late int _likes;
  late int _dislikes;
  late bool _isClosed;
  bool _isExpandedText = false;
  bool _showComments = false;
  bool _hasLiked = false;
  bool _hasDisliked = false;

  @override
  void initState() {
    super.initState();
    _likes = widget.post.likes;
    _dislikes = widget.post.dislikes;
    _isClosed = widget.post.isClosed;
  }

  // Lógica para cerrar/abrir hilo
  void _toggleThreadStatus() {
    setState(() {
      _isClosed = !_isClosed;
      // Actualizamos la entidad original (simulación de backend)
      widget.post.isClosed = _isClosed;
    });
  }

  // Lógica eliminar mensaje
  void _deletePost() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E2C),
        title: const Text("Eliminar Mensaje", style: TextStyle(color: Colors.white)),
        content: const Text("¿Estás seguro de que quieres eliminar este mensaje?", style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text("Cancelar")),
          TextButton(
            onPressed: () {
              setState(() {
                widget.post.isHidden = true; // Lo ocultamos
              });
              Navigator.of(ctx).pop();
            },
            child: const Text("Eliminar", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.post.isHidden) return const SizedBox.shrink(); // Si se borró, no muestra nada

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E2C),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. HEADER (Avatar, Nombre, Badge Cerrado)
          Row(
            children: [
              CircleAvatar(
                backgroundColor: widget.post.isAuthority ? AppTheme.primaryBlue : Colors.grey.shade700,
                child: Text(widget.post.authorName[0], style: const TextStyle(color: Colors.white)),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.post.authorName,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      widget.post.timeAgo,
                      style: const TextStyle(color: Colors.white54, fontSize: 12),
                    ),
                  ],
                ),
              ),
              if (_isClosed)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryBlue,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text("Cerrado", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                ),
            ],
          ),
          
          const SizedBox(height: 12),

          // 2. CONTENIDO (Titulo y Texto Expandible)
          Text(widget.post.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 5),
          
          // Lógica "Ver Más" manual
          LayoutBuilder(builder: (context, constraints) {
            final textSpan = TextSpan(text: widget.post.content, style: const TextStyle(color: Colors.white70));
            final textPainter = TextPainter(text: textSpan, maxLines: 2, textDirection: TextDirection.ltr)..layout(maxWidth: constraints.maxWidth);
            
            final isOverflowing = textPainter.didExceedMaxLines;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.post.content,
                  style: const TextStyle(color: Colors.white70, height: 1.4),
                  maxLines: _isExpandedText ? null : 2,
                  overflow: _isExpandedText ? TextOverflow.visible : TextOverflow.ellipsis,
                ),
                if (isOverflowing && !_isExpandedText)
                  GestureDetector(
                    onTap: () => setState(() => _isExpandedText = true),
                    child: const Text("...Ver Más", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
              ],
            );
          }),

          const SizedBox(height: 15),

          // 3. BARRA DE ACCIONES (Likes, Respuestas, Menú)
          Row(
            children: [
              // Like
              _ActionButton(
                icon: _hasLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                label: "$_likes",
                color: _hasLiked ? AppTheme.primaryBlue : Colors.white54,
                onTap: () => setState(() {
                  if (!_hasLiked) _likes++; else _likes--;
                  _hasLiked = !_hasLiked;
                  if (_hasDisliked) { _dislikes--; _hasDisliked = false; }
                }),
              ),
              const SizedBox(width: 15),
              // Dislike
              _ActionButton(
                icon: _hasDisliked ? Icons.thumb_down : Icons.thumb_down_outlined,
                label: _dislikes > 0 ? "$_dislikes" : null,
                color: _hasDisliked ? Colors.red : Colors.white54,
                onTap: () => setState(() {
                  if (!_hasDisliked) _dislikes++; else _dislikes--;
                  _hasDisliked = !_hasDisliked;
                  if (_hasLiked) { _likes--; _hasLiked = false; }
                }),
              ),
              
              const Spacer(),

              // Botón Respuestas (Con flecha giratoria)
              GestureDetector(
                onTap: () => setState(() => _showComments = !_showComments),
                child: Row(
                  children: [
                    const Icon(Icons.chat_bubble_outline, color: Colors.white54, size: 18),
                    const SizedBox(width: 5),
                    Text("${widget.post.comments.length} respuestas", style: const TextStyle(color: Colors.white54, fontSize: 12)),
                    AnimatedRotation(
                      turns: _showComments ? 0.25 : 0, // Gira 90 grados
                      duration: const Duration(milliseconds: 200),
                      child: const Icon(Icons.chevron_right, color: Colors.white54),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 10),

              // MENÚ DE 3 PUNTOS
              Theme(
                data: Theme.of(context).copyWith(cardColor: const Color(0xFF2C2C2E)),
                child: PopupMenuButton<String>(
                  icon: const Icon(Icons.more_horiz, color: Colors.white54),
                  onSelected: (value) {
                    if (value == 'delete') _deletePost();
                    if (value == 'toggle_thread') _toggleThreadStatus();
                    // 'report' no hace nada visual en este demo
                  },
                  itemBuilder: (context) {
                    if (widget.post.isMyPost) {
                      // Opciones para "Usuario 1"
                      return [
                         PopupMenuItem(
                          value: 'toggle_thread',
                          child: Text(_isClosed ? "Re-abrir Hilo" : "Cerrar Hilo", style: const TextStyle(color: Colors.white)),
                        ),
                        const PopupMenuItem(
                          value: 'delete',
                          child: Text("Eliminar Mensaje", style: TextStyle(color: Colors.red)),
                        ),
                      ];
                    } else {
                      // Opciones para otros
                      return [
                        const PopupMenuItem(
                          value: 'report',
                          child: Text("Denunciar", style: TextStyle(color: Colors.white)),
                        ),
                      ];
                    }
                  },
                ),
              ),
            ],
          ),

          // 4. SECCIÓN DE COMENTARIOS (Hilos)
          if (_showComments) ...[
            const SizedBox(height: 15),
            const Divider(color: Colors.white10),
            if (widget.post.comments.isEmpty)
               const Padding(
                 padding: EdgeInsets.symmetric(vertical: 10),
                 child: Text("Todavía no hay ninguna respuesta", style: TextStyle(color: Colors.white38, fontStyle: FontStyle.italic, fontSize: 12)),
               )
            else
              // Lista de comentarios anidados
              Column(
                children: widget.post.comments.map((comment) => _CommentItem(comment: comment)).toList(),
              ),

            // BOTÓN DE RESPONDER (Solo si NO está cerrado y (es Autor o Autoridad))
            // Para el demo, asumimos que "Usuario 1" puede responder a SU propio hilo si no está cerrado
            if (!_isClosed && (widget.post.isMyPost || widget.post.isAuthority))
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Row(
                  children: const [
                     Icon(Icons.reply, color: Colors.white54, size: 18),
                     SizedBox(width: 8),
                     Text("Responder...", style: TextStyle(color: Colors.white54)),
                  ],
                ),
              )
          ],
        ],
      ),
    );
  }
}

// Widget auxiliar pequeño para iconos de acción
class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String? label;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({required this.icon, this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, color: color, size: 18),
          if (label != null) ...[
            const SizedBox(width: 4),
            Text(label!, style: TextStyle(color: color, fontSize: 12)),
          ]
        ],
      ),
    );
  }
}

// Widget para dibujar cada comentario en el hilo
class _CommentItem extends StatelessWidget {
  final CommentEntity comment;
  const _CommentItem({required this.comment});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 10, left: 10), // Indentación del hilo
      padding: const EdgeInsets.only(left: 10),
      decoration: const BoxDecoration(
        border: Border(left: BorderSide(color: Colors.white24, width: 2)), // Línea vertical del hilo
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                comment.authorName, 
                style: TextStyle(
                  color: comment.isAuthority ? AppTheme.primaryBlue : Colors.white, 
                  fontWeight: FontWeight.bold, 
                  fontSize: 13
                )
              ),
              const SizedBox(width: 8),
              Text(comment.timeAgo, style: const TextStyle(color: Colors.white38, fontSize: 11)),
            ],
          ),
          const SizedBox(height: 4),
          Text(comment.content, style: const TextStyle(color: Colors.white70, fontSize: 13)),
        ],
      ),
    );
  }
}