import 'package:flutter/material.dart';

class CommentEntity {
  final String authorName;
  final String timeAgo;
  final String content;
  final bool isAuthority; // Para resaltar comentarios de Protección Civil

  CommentEntity({
    required this.authorName,
    required this.timeAgo,
    required this.content,
    this.isAuthority = false,
  });
}

class PostEntity {
  final String id;
  final String authorName;
  final String timeAgo;
  final String title;
  final String content;
  final bool isMyPost; // Si es "Usuario 1"
  final bool isAuthority; // Si es RiverSafe Admin
  
  // Estados mutables (que pueden cambiar en la UI)
  int likes;
  int dislikes;
  bool isClosed;
  bool isHidden; // Para la función de "Eliminar"
  final List<CommentEntity> comments;

  PostEntity({
    required this.id,
    required this.authorName,
    required this.timeAgo,
    required this.title,
    required this.content,
    this.isMyPost = false,
    this.isAuthority = false,
    required this.likes,
    required this.dislikes,
    this.isClosed = false,
    this.isHidden = false,
    required this.comments,
  });
}

// --- DATOS DE EJEMPLO (MOCK DATA) ---
List<PostEntity> getMockPosts() {
  return [
    PostEntity(
      id: '1',
      authorName: 'Alexa Perez',
      timeAgo: 'Hace 1 hora',
      title: '¿Nogales esta a salvo?',
      content: 'Como bien saben Magueyes esta en alerta y yo soy de Nogales, pero no han dado ningun aviso oficial por aqui. ¿Alguien sabe si el caudal afecta nuestra zona o si debemos preparar mochilas de emergencia?',
      likes: 4,
      dislikes: 0,
      comments: [
        CommentEntity(authorName: 'Pedro S.', timeAgo: 'Hace 50 min', content: 'Por ahora mantenganse alerta y preparense para una evacuación si es que viven muy cerca del caudal.', isAuthority: true,),
        CommentEntity(authorName: 'Alexa P.', timeAgo: 'Hace 30 min', content: 'Muchisimas gracias, empezare a prepararme.'),
      ],
    ),
    PostEntity(
      id: '2',
      authorName: 'RiverSafe Admin',
      timeAgo: 'Hace 2 horas',
      title: 'Evacuación iniciada en Magueyes, esten alerta.',
      content: 'Mantenganse informados por las autoridades, los datos capturados indican que el rio ha superado el umbral critico. Se han habilitado albergues en la zona centro. Por favor no intenten cruzar corrientes.',
      isAuthority: true,
      isClosed: true, // Hilo cerrado
      likes: 7,
      dislikes: 0,
      comments: [], // "Todavía no hay ninguna respuesta" (simulado visualmente)
    ),
    PostEntity(
      id: '3',
      authorName: 'Ignacia Juarez',
      timeAgo: 'Hace 4 horas',
      title: '¿Cuales son los planes de evacuación en Chichipica?',
      content: 'Soy jefa de manzana y la mayoria no sabe que hacer si se desborda el rio, me podrian orientar? Necesitamos saber las rutas exactas.',
      isClosed: true,
      likes: 5,
      dislikes: 0,
      comments: [
        CommentEntity(
          authorName: 'Protección Civil',
          timeAgo: 'Hace 4 horas',
          content: 'Hola, por supuesto, mire aqui esta el link con toda la información: https://plan_evacuacion.com.mx',
          isAuthority: true,
        ),
        CommentEntity(
          authorName: 'Ignacia Juarez',
          timeAgo: 'Hace 3 horas',
          content: '¡Muchas gracias! Que rapida atención. Me aseguraré de pasarle la información a toda la comunidad.',
        ),
      ],
    ),
    PostEntity(
      id: '4',
      authorName: 'Usuario 1', // TU USUARIO (Antes Juan Lopez)
      timeAgo: 'Hace 6 horas',
      title: 'Tienen planeado implementar mas dispositivos?',
      content: 'Quisiera saber si piensan poner mas dispositivos y en que rios, ya que un familiar vive en Puebla y nos preocupa mucho la falta de monitoreo ahi.',
      isMyPost: true, // ESTO HABILITA LA LÓGICA DE BORRAR/CERRAR
      likes: 6,
      dislikes: 0,
      comments: [
         CommentEntity(
          authorName: 'Protección Civil',
          timeAgo: 'Hace 4 horas',
          content: 'Hola, por supuesto que si, con RiverSafe queremos expandirnos, por ahora solo es en algunos rios de Veracruz, pero depsues de cubrir los mas peligrosos pasaran a estados aledaños.',
          isAuthority: true,
        ),
      ],
    ),
    PostEntity(
      id: '5',
      authorName: 'Jimena Cortez',
      timeAgo: 'Hace 1 hora',
      title: 'Buenos Dias',
      content: 'Solo para avisar que hoy estare vendiendo comida a domicilio, mas informes al 555-1234. Tenemos antojitos y envios gratis.',
      likes: 0,
      dislikes: 4, // Ejemplo de dislike
      comments: [],
    ),
  ];
}