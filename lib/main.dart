import 'package:flutter/material.dart';
import 'package:transparent_image/transparent_image.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const title = 'Galería con Fade-in';

    // 1. Aquí creamos la lista con las URLs de todas las imágenes.
    //    Puedes agregar o quitar las que quieras.
    final List<String> imageUrls = [
      'https://picsum.photos/id/237/300/300',
      'https://picsum.photos/id/238/300/300',
      'https://picsum.photos/id/239/300/300',
      'https://picsum.photos/id/240/300/300',
      'https://picsum.photos/id/241/300/300',
      'https://picsum.photos/id/242/300/300',
      'https://picsum.photos/id/243/300/300',
      'https://picsum.photos/id/244/300/300',
      'https://www.google.com/url?sa=i&url=https%3A%2F%2Fmx.pinterest.com%2Fpin%2F1039979738946573578%2F&psig=AOvVaw1m2zGbcPxCoirGtWWdPcPg&ust=1759848515785000&source=images&cd=vfe&opi=89978449&ved=0CBUQjRxqFwoTCNjo8-Loj5ADFQAAAAAdAAAAABAE',
    ];

    return MaterialApp(
      title: title,
      home: Scaffold(
        appBar: AppBar(title: const Text(title)),
        // 2. Usamos GridView.builder para construir la cuadrícula eficientemente.
        body: GridView.builder(
          // itemCount le dice al GridView cuántos elementos va a construir.
          itemCount: imageUrls.length,

          // gridDelegate define cómo se verá la cuadrícula.
          // En este caso, tendrá 2 columnas.
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // Número de columnas
            crossAxisSpacing: 4.0, // Espacio horizontal entre imágenes
            mainAxisSpacing: 4.0, // Espacio vertical entre imágenes
          ),

          // 3. itemBuilder es la función que construye cada celda de la cuadrícula.
          //    Se ejecuta una vez por cada imagen en tu lista.
          itemBuilder: (BuildContext context, int index) {
            // Por cada imagen, retornamos el widget FadeInImage.
            return FadeInImage.memoryNetwork(
              // El placeholder que ya conoces.
              placeholder: kTransparentImage,

              // Obtenemos la URL de la lista usando el 'index'.
              image: imageUrls[index],

              // Esto hace que la imagen ocupe todo el espacio de su celda.
              fit: BoxFit.cover,
            );
          },
        ),
      ),
    );
  }
}
