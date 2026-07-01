import 'dart:io';

import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:sqflite_program/domain/cita_repository.dart';
import 'package:sqflite_program/models/cita.dart';

Future<void> main() async {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  print('=== Formulario de citas ===');
  final nombre = _readNonEmpty('Nombre');
  final fechaCita = _readDate('Fecha de la cita (YYYY-MM-DD HH:MM)');

  final cita = Cita(nombre: nombre, fechaCita: fechaCita);
  final repo = CitaRepository();
  final id = await repo.insertCita(cita);

  print('\nCita creada correctamente con ID: $id');

  final citas = await repo.getCitas();
  print('\n=== Citas almacenadas ===');
  for (final c in citas) {
    print('ID: ${c.id} | Nombre: ${c.nombre} | Fecha: ${c.fechaCita}');
  }
}

String _readNonEmpty(String label) {
  while (true) {
    stdout.write('$label: ');
    final input = stdin.readLineSync()?.trim();
    if (input != null && input.isNotEmpty) {
      return input;
    }
    print('Por favor ingresa un valor válido.');
  }
}

DateTime _readDate(String label) {
  while (true) {
    stdout.write('$label: ');
    final input = stdin.readLineSync()?.trim();
    if (input != null && input.isNotEmpty) {
      try {
        if (input.length <= 10) {
          return DateTime.parse('$input 00:00:00');
        }
        return DateTime.parse(input.replaceFirst(' ', 'T'));
      } catch (_) {
        print('Formato inválido. Usa YYYY-MM-DD o YYYY-MM-DD HH:MM.');
      }
    } else {
      print('Por favor ingresa una fecha.');
    }
  }
}
