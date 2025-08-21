import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Ejemplo Column Imagenes",
      home: PlantsBook(),
    );
  }
}

class PlantsBook extends StatelessWidget {
  const PlantsBook({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Column con Container")),
      body: Container(
        decoration: const BoxDecoration(color: Colors.black26),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildImageRow('image1.jpg', 'image2.jpg'),
            _buildImageRow('image3.jpg', 'image1.jpg'),
          ],
        ),
      ),
    );
  }

  // fila con dos imágenes decoradas
  Widget _buildImageRow(String img1, String img2) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildDecoratedImage(img1),
        _buildDecoratedImage(img2),
      ],
    );
  }

  // imagen con borde, margen y tamaño fijo
  Widget _buildDecoratedImage(String imgName) {
    return Container(
      width: 100, 
      height: 100, 
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        border: Border.all(width: 2, color: Colors.black38),
        borderRadius: const BorderRadius.all(Radius.circular(8)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset('images/$imgName', fit: BoxFit.cover),
      ),
    );
  }
}
