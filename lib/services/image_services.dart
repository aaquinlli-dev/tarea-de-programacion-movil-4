import 'dart:io';

import 'package:image_picker/image_picker.dart';

class ImageService {
  final ImagePicker _picker = ImagePicker();

  Future<File?> abrirGaleria() async {
    final XFile? imagen = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (imagen == null) return null;

    return File(imagen.path);
  }

  Future<File?> abrirCamara() async {
    final XFile? imagen = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
    );

    if (imagen == null) return null;

    return File(imagen.path);
  }
}