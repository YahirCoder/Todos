import 'package:flutter/material.dart';
// Asegúrate de importar tu home_page
import 'package:todosenuno/screens/home_page.dart'; 

// Esta es la función 'main' que faltaba
void main() {
  // Aquí puedes poner la inicialización de Firebase más adelante
  // WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp();
  
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mi App de Flutter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: HomePage(), // Esta es la primera pantalla que se muestra
    );
  }
}