# sqfliteProgram

Una aplicación de consola en Dart que demuestra el uso de un módulo de datos con `sqflite` para gestionar una base de datos local.

## Descripción

Este proyecto muestra una estructura típica de paquete de Dart con:
- Punto de entrada en `bin/sqflite_program.dart`
- Código de biblioteca reusable en `lib/`
- Helper de base de datos en `lib/data/database_helper.dart`
- Repositorio de dominio en `lib/domain/cita_repository.dart`
- Modelo de datos en `lib/models/cita.dart`
- Pruebas unitarias en `test/sqflite_program_test.dart`

## Características

- Persistencia local usando `sqflite`
- Abstracción de acceso a datos mediante un repositorio
- Modelo de entidad `Cita` para representar registros
- Ejemplo de inicialización y uso en la consola
- Estructura preparada para pruebas unitarias

## Estructura del proyecto

- `bin/`: archivo ejecutable principal
- `lib/`: código de biblioteca y lógica de negocio
- `lib/data/`: implementación del helper de SQLite
- `lib/domain/`: capa de dominio / repositorio
- `lib/models/`: definiciones de modelos de datos
- `test/`: pruebas automatizadas

## Requisitos

- Dart SDK
- Dependencias del proyecto definidas en `pubspec.yaml`

## Instalación

1. Clona el repositorio.
2. Desde la raíz del proyecto, ejecuta:

```bash
dart pub get
```

## Uso

Para ejecutar la aplicación desde la línea de comandos:

```bash
dart run bin/sqflite_program.dart
```

## Pruebas

Ejecuta las pruebas unitarias con:

```bash
dart test
```
