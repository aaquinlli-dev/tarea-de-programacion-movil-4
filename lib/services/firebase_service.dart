import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

import '../models/imagen_model.dart';

class FirebaseService {
  final FirebaseStorage storage = FirebaseStorage.instance;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<String> subirImagen(File imagen) async {
    final nombre = "${DateTime.now().millisecondsSinceEpoch}.jpg";
    final Reference ref = storage.ref().child("imagenes/$nombre");

    final UploadTask uploadTask = ref.putFile(imagen);
    final TaskSnapshot snapshot = await uploadTask;

    return await snapshot.ref.getDownloadURL();
  }

  Future<void> guardarImagen(String url) async {
    await firestore.collection("imagenes").add({
      "url": url,
      "nombre": DateTime.now().millisecondsSinceEpoch.toString(),
      "fecha": DateTime.now().toIso8601String(),
    });
  }

  Stream<List<ImagenModel>> obtenerImagenes() {
    return firestore
        .collection("imagenes")
        .orderBy("fecha", descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            return ImagenModel.fromMap(doc.id, doc.data());
          }).toList();
        });
  }

  Future<void> eliminar(String id) async {
    await firestore.collection("imagenes").doc(id).delete();
  }
}