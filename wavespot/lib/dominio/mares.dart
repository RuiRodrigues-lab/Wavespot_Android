import 'dart:math' as math;

import 'package:meta/meta.dart';

import 'dias.dart';
import 'numeros.dart';
import 'previsao.dart';

enum TipoDeMare { cheia, vazia }

@immutable
class Mare {
  const Mare({required this.quando, required this.diasAteLa});

  /// Hora do sítio, arredondada a 10 minutos: o modelo não dá mais do que isso.
  final DateTime quando;

  /// 0 é hoje e 1 é amanhã, no calendário do sítio.
  final int diasAteLa;
}

/// O modelo dá as marés sempre mais cedo do que as tabelas: entre 34 e 37
/// minutos, em 290 marés de Lagos, Leixões e Ponta Delgada em dezembro de 2026.
const _acertoEmSegundos = 35 * 60;

const _valoresMinimos = 24;
const _amplitudeMinima = 0.2;
const _dezMinutos = 600;
const _umDia = 86400;

/// A próxima maré cheia ou vazia depois de [agora].
///
/// Procura o primeiro máximo (ou mínimo) da altura do mar hora a hora. A hora
/// certa fica entre duas horas e vem da parábola que passa nos três pontos à
/// volta. Sem dados, ou quando o mar quase não tem maré, devolve `null`.
Mare? proximaMare(PrevisaoMar mar, TipoDeMare tipo, DateTime agora) {
  final sentido = tipo == TipoDeMare.cheia ? 1.0 : -1.0;
  final alturas = [
    for (final hora in mar.horas)
      if (hora.nivel case final nivel?) nivel * sentido else null,
  ];
  final lidas = alturas.nonNulls.toList();
  if (lidas.length < _valoresMinimos ||
      lidas.reduce(math.max) - lidas.reduce(math.min) < _amplitudeMinima) {
    return null;
  }
  final fuso = mar.fuso.inSeconds;
  final agoraEmSegundos = agora.millisecondsSinceEpoch / 1000;
  for (var i = 1; i < alturas.length - 1; i++) {
    final (a, b, c) = (alturas[i - 1], alturas[i], alturas[i + 1]);
    if (a == null || b == null || c == null || b < a || b <= c) continue;
    final quando =
        mar.horas[i].instante.millisecondsSinceEpoch / 1000 +
        3600 * (a - c) / (2 * (a - 2 * b + c)) +
        _acertoEmSegundos;
    if (quando <= agoraEmSegundos) continue;
    final local = arredondar((quando + fuso) / _dezMinutos) * _dezMinutos;
    final hoje = ((agoraEmSegundos + fuso) / _umDia).floor() * _umDia;
    final noSitio = _doSitio(local);
    return Mare(quando: noSitio, diasAteLa: diasEntre(_doSitio(hoje), noSitio));
  }
  return null;
}

DateTime _doSitio(int segundos) =>
    DateTime.fromMillisecondsSinceEpoch(segundos * 1000, isUtc: true);
