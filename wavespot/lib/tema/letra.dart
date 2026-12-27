import 'package:flutter/painting.dart';

import 'cores.dart';

/// Os tamanhos de letra da app. A letra é a do sistema.
abstract final class Letra {
  static const nomeDaPraia = TextStyle(
    letterSpacing: 0,
    fontSize: 24,
    height: 1.25,
    fontWeight: FontWeight.w600,
    color: Cores.texto,
  );
  static const indicador = TextStyle(
    letterSpacing: 0,
    fontSize: 22,
    height: 1.25,
    fontWeight: FontWeight.w700,
    color: Cores.primaria,
  );
  static const cabecalho = TextStyle(
    letterSpacing: 0,
    fontSize: 18,
    height: 1.3,
    color: Cores.texto,
  );
  static const titulo = TextStyle(
    letterSpacing: 0,
    fontSize: 16,
    height: 1.4,
    fontWeight: FontWeight.w600,
    color: Cores.texto,
  );
  static const corpo = TextStyle(
    letterSpacing: 0,
    fontSize: 14,
    height: 1.5,
    color: Cores.texto,
  );
  static const corpoForte = TextStyle(
    letterSpacing: 0,
    fontSize: 14,
    height: 1.5,
    fontWeight: FontWeight.w600,
    color: Cores.texto,
  );
  static const destaque = TextStyle(
    letterSpacing: 0,
    fontSize: 14,
    height: 1.5,
    fontWeight: FontWeight.w600,
    color: Cores.primaria,
  );
  static const legenda = TextStyle(
    letterSpacing: 0,
    fontSize: 13,
    height: 1.45,
    color: Cores.textoSecundario,
  );
  static const nota = TextStyle(
    letterSpacing: 0,
    fontSize: 12,
    height: 1.4,
    color: Cores.textoSecundario,
  );
}
