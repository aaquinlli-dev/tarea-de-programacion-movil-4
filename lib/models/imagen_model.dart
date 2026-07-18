class ImagenModel {
  final String id;
  final String url;
  final String nombre;
  final DateTime fecha;

  ImagenModel({
    required this.id,
    required this.url,
    required this.nombre,
    required this.fecha,
  });

  factory ImagenModel.fromMap(String id, Map<String, dynamic> data) {
    return ImagenModel(
      id: id,
      url: data["url"] ?? "",
      nombre: data["nombre"] ?? "",
      fecha: DateTime.parse(data["fecha"]),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "url": url,
      "nombre": nombre,
      "fecha": fecha.toIso8601String(),
    };
  }
}