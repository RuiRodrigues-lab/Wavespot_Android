import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum TipoDeMensagem { sucesso, erro, aviso, informacao }

/// Uma mensagem curta, já na língua da app.
@immutable
class Mensagem {
  const Mensagem(this.texto, this.tipo);

  final String texto;
  final TipoDeMensagem tipo;
}

/// A mensagem à vista, ou `null`. Uma nova substitui a anterior.
final mensagemProvider = NotifierProvider<MensagemNotifier, Mensagem?>(
  MensagemNotifier.new,
);

class MensagemNotifier extends Notifier<Mensagem?> {
  @override
  Mensagem? build() => null;

  /// Duas iguais seguidas são objetos diferentes, por isso a segunda também se
  /// mostra e recomeça a contar o tempo.
  @override
  bool updateShouldNotify(Mensagem? previous, Mensagem? next) =>
      !identical(previous, next);

  void mostrar(String texto, TipoDeMensagem tipo) =>
      state = Mensagem(texto, tipo);

  void fechar() => state = null;
}
