import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/lingua.dart';
import 'dependencias.dart';

final linguaProvider = NotifierProvider<LinguaNotifier, Lingua>(
  LinguaNotifier.new,
);

class LinguaNotifier extends Notifier<Lingua> {
  @override
  Lingua build() => ref.watch(preferenciasProvider).lingua;

  void escolher(Lingua lingua) {
    state = lingua;
    unawaited(ref.read(preferenciasProvider).guardarLingua(lingua));
  }
}
