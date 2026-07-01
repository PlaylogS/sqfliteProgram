import 'package:sqflite_program/domain/cita_repository.dart';
import 'package:sqflite_program/models/cita.dart';
import 'package:test/test.dart';

void main() {
  test('CitaRepository should return a list of Cita objects', () async {
    final repo = CitaRepository();
    final citas = await repo.getCitas();
    expect(citas, isA<List<Cita>>());
  });
}
