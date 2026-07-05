import 'package:sqflite_program/data/database_helper.dart';
import 'package:sqflite_program/models/cita.dart';

class CitaRepository {
  final dbHelper = DatabaseHelper();
  Future<int> insertCita(Cita cita) async {
    final db = await dbHelper.database;
    return await db.insert('citas', cita.toMap());
  }

  Future<List<Cita>> getCitas() async {
    final db = await dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query('citas');
    return List.generate(maps.length, (i) {
      return Cita.fromMap(maps[i]);
    });
  }

  Future<int> deleteCita(int id) async {
    final db = await dbHelper.database;
    return await db.delete('citas', where: 'id = ?', whereArgs: [id]);
  }
}
