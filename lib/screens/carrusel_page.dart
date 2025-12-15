import 'package:flutter/material.dart';

class CarruselPage extends StatelessWidget {
  // Lista de imágenes (pueden ser de la red o locales)
  final List<String> images = [
    '[https://placehold.co/600x400/blue/white?text=Foto+1](https://placehold.co/600x400/blue/white?text=Foto+1)',
    '[https://placehold.co/600x400/red/white?text=Foto+2](https://placehold.co/600x400/red/white?text=Foto+2)',
    '[https://placehold.co/600x400/green/white?text=Foto+3](https://placehold.co/600x400/green/white?text=Foto+3)',
    '[https://placehold.co/600x400/orange/white?text=Foto+4](https://placehold.co/600x400/orange/white?text=Foto+4)',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Programa Carrusel')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Carrusel de Imágenes', style: TextStyle(fontSize: 24)),
            SizedBox(height: 20),
            Container(
              height: 300, // Altura fija para el carrusel
              child: PageView.builder(
                itemCount: images.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: 10.0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      image: DecorationImage(
                        image: NetworkImage(images[index]),
                        fit: BoxFit.cover,
                      ),
                    ),
                    // Opcional: Texto sobre la imagen
                    child: Center(
                      child: Text(
                        'Imagen ${index + 1}',
                        style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold),
                      )
                    ),
                  );
                },
              ),
            ),
            // 
            SizedBox(height: 20),
            Text('Desliza horizontalmente'),
            // Aquí podrías agregar un indicador de página (dots)
          ],
        ),
      ),
    );
  }
}