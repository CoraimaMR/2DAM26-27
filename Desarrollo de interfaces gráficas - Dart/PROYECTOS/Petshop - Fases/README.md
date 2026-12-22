# PetShop - Proyecto completo de Dart

Proyecto de consola que integra los contenidos de las fases 0 a 12:

- POO, herencia y polimorfismo.
- Funciones, colecciones y null safety.
- Extensions y clases genéricas.
- Generators, streams, Future y async/await.
- Supabase y repositorios CRUD.
- Isolates y cálculo concurrente.
- Pruebas unitarias y cobertura.

## Ejecutar

```bash
dart pub get
dart run bin/fases.dart
```

## Probar

```bash
dart test
dart test --coverage=coverage
```

## Analizar

```bash
dart analyze
dart format --output=none --set-exit-if-changed lib test bin
```

## Supabase

La configuración se encuentra en `lib/database/supabase_client.dart`.
Las tablas y políticas SQL de ejemplo están en `sql/`.
