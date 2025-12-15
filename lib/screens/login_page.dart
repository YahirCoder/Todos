import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Clave global para identificar el Form
  final _formKey = GlobalKey<FormState>();

  String _email = '';
  String _password = '';

  void _submitForm() {
    // Primero, valida el formulario
    if (_formKey.currentState!.validate()) {
      // Si es válido, guarda el estado
      _formKey.currentState!.save();
      
      // Aquí iría tu lógica de autenticación (ej. con Firebase Auth)
      print('Email: $_email, Password: $_password');
      
      // Muestra un SnackBar o navega a otra pantalla
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Iniciando sesión...')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // SingleChildScrollView permite hacer scroll si el teclado tapa la UI
    return Scaffold(
      appBar: AppBar(title: Text('Programa Login')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey, // Asigna la clave al formulario
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                // 
                FlutterLogo(size: 100), // Placeholder para tu logo
                SizedBox(height: 30),
                
                TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Correo Electrónico',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    prefixIcon: Icon(Icons.email),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor, ingresa tu correo';
                    }
                    if (!value.contains('@')) {
                      return 'Ingresa un correo válido';
                    }
                    return null; // Válido
                  },
                  onSaved: (value) => _email = value!,
                ),
                SizedBox(height: 20),
                
                TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Contraseña',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    prefixIcon: Icon(Icons.lock),
                  ),
                  obscureText: true, // Oculta el texto de la contraseña
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor, ingresa tu contraseña';
                    }
                    if (value.length < 6) {
                      return 'La contraseña debe tener al menos 6 caracteres';
                    }
                    return null; // Válido
                  },
                  onSaved: (value) => _password = value!,
                ),
                SizedBox(height: 30),
                
                ElevatedButton(
                  onPressed: _submitForm,
                  child: Text('Iniciar Sesión'),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}