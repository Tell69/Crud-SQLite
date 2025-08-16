class Note {
  int? id;
  String titulo;
  String contenido;
  DateTime fecha;

  Note({
    this.id,
    required this.titulo,
    required this.contenido,
    required this.fecha,
  });

  // Convertir Note a Map para SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'titulo': titulo,
      'contenido': contenido,
      'fecha': fecha.millisecondsSinceEpoch,
    };
  }

  // Crear Note desde Map de SQLite
  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'],
      titulo: map['titulo'],
      contenido: map['contenido'],
      fecha: DateTime.fromMillisecondsSinceEpoch(map['fecha']),
    );
  }

  // Copiar nota con cambios
  Note copyWith({
    int? id,
    String? titulo,
    String? contenido,
    DateTime? fecha,
  }) {
    return Note(
      id: id ?? this.id,
      titulo: titulo ?? this.titulo,
      contenido: contenido ?? this.contenido,
      fecha: fecha ?? this.fecha,
    );
  }
}