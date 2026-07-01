class Cita {
  final int? id;
  final String? nombre;
  final DateTime fechaCita;

  Cita({this.id, required this.nombre, required this.fechaCita});

  factory Cita.fromMap(Map<String, dynamic> map) {
    return Cita(
      id: map['id'] as int?,
      nombre: map['nombre'] as String,
      fechaCita: DateTime.parse(map['fechaCita']),
    );
  }

  Map<String, dynamic> toMap() {
    return {'id': id, 'nombre': nombre, 'fechaCita': fechaCita.toIso8601String()};
  }
}
