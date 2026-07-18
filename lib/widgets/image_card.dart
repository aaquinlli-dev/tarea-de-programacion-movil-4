import 'package:flutter/material.dart';

import '../models/imagen_model.dart';
import '../services/firebase_service.dart';

class ImageCard extends StatelessWidget {
  final ImagenModel imagen;

  const ImageCard({
    super.key,
    required this.imagen,
  });

  @override
  Widget build(BuildContext context) {
    final firebase = FirebaseService();

    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 4,
      child: Stack(
        children: [

          Positioned.fill(
            child: Image.network(
              imagen.url,
              fit: BoxFit.cover,
            ),
          ),

          Positioned(
            right: 5,
            top: 5,
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: IconButton(
                icon: const Icon(
                  Icons.delete,
                  color: Colors.red,
                ),
                onPressed: () async {

                  await firebase.eliminar(imagen.id);

                },
              ),
            ),
          ),

          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              color: Colors.black54,
              padding: const EdgeInsets.all(6),
              child: Text(
                imagen.nombre,
                style: const TextStyle(
                  color: Colors.white,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
    );
  }
}