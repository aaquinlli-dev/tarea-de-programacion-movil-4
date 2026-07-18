import 'dart:io';

import 'package:flutter/material.dart';

import '../services/image_services.dart';
import '../services/firebase_service.dart';
import 'galeria_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  File? imagen;

  String? url;

  bool cargando = false;

  final ImageService imageService = ImageService();

  final FirebaseService firebase = FirebaseService();

  Future<void> seleccionarGaleria() async {
    final File? img = await imageService.abrirGaleria();

    if (img == null) return;

    setState(() {
      imagen = img;
    });
  }

  Future<void> tomarFoto() async {
    final File? img = await imageService.abrirCamara();

    if (img == null) return;

    setState(() {
      imagen = img;
    });
  }

  Future<void> subirImagen() async {
    if (imagen == null) return;

    setState(() {
      cargando = true;
    });

    try {
      final String enlace = await firebase.subirImagen(imagen!);

      await firebase.guardarImagen(enlace);

      setState(() {
        url = enlace;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Imagen subida correctamente"),
          ),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const GaleriaScreen(),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString()),
          ),
        );
      }
    }

    if (mounted) {
      setState(() {
        cargando = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cámara en la Nube"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            if (imagen != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.file(
                  imagen!,
                  height: 300,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              )
            else
              Container(
                height: 300,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Center(
                  child: Icon(
                    Icons.image,
                    size: 100,
                  ),
                ),
              ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.camera_alt),
                label: const Text("Tomar Foto"),
                onPressed: tomarFoto,
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.photo),
                label: const Text("Abrir Galería"),
                onPressed: seleccionarGaleria,
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                icon: const Icon(Icons.cloud_upload),
                label: const Text("Subir a Firebase"),
                onPressed: subirImagen,
              ),
            ),

            const SizedBox(height: 20),

            if (cargando)
              const LinearProgressIndicator(),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.photo_library),
                label: const Text("Ver Galería"),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const GaleriaScreen(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}