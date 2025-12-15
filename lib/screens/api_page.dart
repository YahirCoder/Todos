import 'package:flutter/material.dart';
import 'package:http/http.dart' as http; // Importa el paquete http
import 'dart:convert'; // Para jsonDecode

// Clase simple para modelar los datos de la API (ejemplo)
class Post {
  final int id;
  final String title;
  final String body;

  Post({required this.id, required this.title, required this.body});

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(id: json['id'], title: json['title'], body: json['body']);
  }
}

class ApiPage extends StatefulWidget {
  @override
  // ¡AQUÍ ESTÁ LA CORRECCIÓN!
  _ApiPageState createState() => _ApiPageState(); // Debe ser _ApiPageState (con guion bajo)
}

class _ApiPageState extends State<ApiPage> {
  // El Future que obtendrá los datos
  late Future<List<Post>> futurePosts;

  @override
  void initState() {
    super.initState();
    // Inicia la carga de datos cuando la pantalla se crea
    futurePosts = fetchPosts();
  }

  // Función asíncrona para obtener datos de la API
  Future<List<Post>> fetchPosts() async {
    // Usamos una API de prueba
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/posts'),
    );

    if (response.statusCode == 200) {
      // Éxito
      List<dynamic> jsonList = jsonDecode(response.body);
      return jsonList.map((json) => Post.fromJson(json)).toList();
    } else {
      // Error
      throw Exception('Fallo al cargar los posts');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Programa API')),
      body: Center(
        child: FutureBuilder<List<Post>>(
          future: futurePosts, // El future que debe resolver
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              // 1. Estado de Carga
              return CircularProgressIndicator();
            } else if (snapshot.hasError) {
              // 2. Estado de Error
              return Text('Error: ${snapshot.error}');
            } else if (snapshot.hasData) {
              // 3. Estado de Éxito (Datos recibidos)
              return ListView.builder(
                itemCount: snapshot.data!.length,
                itemBuilder: (context, index) {
                  Post post = snapshot.data![index];
                  return ListTile(
                    leading: CircleAvatar(
                      // Un poco de estilo
                      child: Text(post.id.toString()),
                    ),
                    title: Text(
                      post.title,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(post.body),
                  );
                },
              );
            }

            // Por defecto (aunque no debería llegar aquí)
            return Text('Iniciando carga...');
          },
        ),
      ),
    );
  }
}
