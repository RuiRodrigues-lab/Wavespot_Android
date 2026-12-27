import 'dart:async';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Carrega as letras que vêm com o Flutter, para as imagens de teste terem
/// texto legível em vez de quadrados.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  final pasta = _pastaDasLetras();
  if (pasta != null) {
    await _carregar('Roboto', [
      for (final peso in ['regular', 'medium', 'bold'])
        File('${pasta.path}/roboto-$peso.ttf'),
    ]);
    await _carregar('MaterialIcons', [
      File('${pasta.path}/materialicons-regular.otf'),
    ]);
  }
  // Cada teste tem a sua base de dados, em memória.
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  await testMain();
}

Directory? _pastaDasLetras() {
  final raiz = Platform.environment['FLUTTER_ROOT'];
  if (raiz == null) return null;
  final pasta = Directory('$raiz/bin/cache/artifacts/material_fonts');
  return pasta.existsSync() ? pasta : null;
}

Future<void> _carregar(String familia, List<File> ficheiros) {
  final letra = FontLoader(familia);
  for (final ficheiro in ficheiros) {
    letra.addFont(
      Future.value(ByteData.sublistView(ficheiro.readAsBytesSync())),
    );
  }
  return letra.load();
}
