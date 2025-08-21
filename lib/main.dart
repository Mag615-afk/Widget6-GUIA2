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
          children: [
            _buildImageRow('image1.jpg', 'image1.jpg'),
            _buildImageRow('image1.jpg', 'image1.jpg'), // 👈 puedes repetir o usar más imágenes
          ],
        ),
      ),
    );
  }

  // fila con dos imágenes decoradas
  Widget _buildImageRow(String img1, String img2) {
    return Row(
      children: [
        _buildDecoratedImage(img1),
        _buildDecoratedImage(img2),
      ],
    );
  }

  // imagen con borde y margen
  Widget _buildDecoratedImage(String imgName) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          border: Border.all(width: 2, color: Colors.black38),
          borderRadius: const BorderRadius.all(Radius.circular(8)),
        ),
        child: Image.asset('images/$imgName', fit: BoxFit.cover),
      ),
    );
  }
}

