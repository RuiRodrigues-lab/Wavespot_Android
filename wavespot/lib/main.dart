import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'dados/preferencias.dart';
import 'estado/catalogo.dart';
import 'estado/dependencias.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final contentor = ProviderContainer(
    // Quem decide voltar a tentar é a pessoa, com "Tentar de novo".
    retry: (_, _) => null,
    overrides: [
      preferenciasProvider.overrideWithValue(await Preferencias.abrir()),
    ],
  );
  runApp(
    UncontrolledProviderScope(container: contentor, child: const WaveSpotApp()),
  );
  unawaited(_atualizarPraias(contentor));
}

/// Procura uma lista mais recente sem atrasar a abertura. Se falhar, continua a
/// valer a que está no telefone.
Future<void> _atualizarPraias(ProviderContainer contentor) async {
  try {
    await contentor.read(catalogoProvider.future);
    await contentor.read(catalogoProvider.notifier).atualizar();
  } on Object catch (erro) {
    debugPrint('A lista de praias não foi atualizada: $erro');
  }
}
