import 'package:flutter/material.dart';

import '../models/imagen_model.dart';
import '../services/firebase_service.dart';
import '../widgets/image_card.dart';

class GaleriaScreen extends StatelessWidget {
  const GaleriaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final FirebaseService firebase = FirebaseService();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Galería en la Nube"),
      ),
      body: StreamBuilder<List<ImagenModel>>(
        stream: firebase.obtenerImagenes(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(snapshot.error.toString()),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text("No existen imágenes"),
            );
          }

          final imagenes = snapshot.data!;

          return GridView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: imagenes.length,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
            itemBuilder: (_, index) {
              return ImageCard(
                imagen: imagenes[index],
              );
            },
          );
        },
      ),
    );
  }
}