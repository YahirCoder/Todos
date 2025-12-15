import 'package:flutter/material.dart';
// Importa aquí todas las páginas (programas) que crearás
// Asegúrate que el nombre 'todosenuno' sea correcto
import 'package:todosenuno/screens/contador_page.dart';
import 'package:todosenuno/screens/login_page.dart';
import 'package:todosenuno/screens/carrusel_page.dart';
import 'package:todosenuno/screens/api_page.dart';
// import 'package:todosenuno/screens/formulario_page.dart'; // Descomenta cuando lo crees

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('App Principal'),
        backgroundColor: Colors.indigo, // Un poco de estilo
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        // Este es el menú lateral
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              child: Text(
                'Mis Programas',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
              decoration: BoxDecoration(color: Colors.indigo),
            ),
            ListTile(
              leading: Icon(Icons.calculate),
              title: Text('1. Programa Contador'),
              onTap: () {
                // Lógica de navegación
                Navigator.pop(context); // Cierra el drawer
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ContadorPage()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.login),
              title: Text('2. Programa Login'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginPage()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.image),
              title: Text('3. Programa Carrusel'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CarruselPage()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.public),
              title: Text('4. Programa API'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ApiPage()),
                );
              },
            ),
            // ... Agrega aquí los demás programas
          ],
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.menu_open, size: 100, color: Colors.indigo[200]),
              SizedBox(height: 20),
              Text(
                'Bienvenido a tu App',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(
                'Selecciona un programa del menú lateral (deslizando desde la izquierda) para comenzar.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey[700]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
