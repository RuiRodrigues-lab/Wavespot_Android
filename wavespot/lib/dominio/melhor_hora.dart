import 'dart:math' as math;

import 'package:meta/meta.dart';

import 'dias.dart';
import 'numeros.dart';
import 'previsao.dart';

const _horasDoPeriodo = 3;
const _primeiraHora = 8;
const _ultimaHora = 20;
const _codigoDeTrovoada = 95;

/// Uma razão para levar um casaco, ou para ficar em casa.
enum ContraDaPraia { trovoada, chuva, vento, fresco, calor }

/// As horas com sol de um dia e o melhor período para estar na praia.
@immutable
class MelhorHora {
  const MelhorHora._({
    required this.horas,
    required this.inicioDoPeriodo,
    required this.tamanhoDoPeriodo,
    required this.jaComecou,
  });

  /// Escolhe as 3 horas seguidas com maior nota. Devolve `null` se já não há
  /// horas de sol nesse [dia].
  ///
  /// [agora] é a hora do sítio e só serve para saber se o período já começou.
  static MelhorHora? calcular(
    List<HoraPrevista> horas,
    DateTime dia, {
    DateTime? agora,
  }) {
    final comSol = [
      for (final hora in horas)
        if (diaDe(hora.quando) == diaDe(dia) &&
            hora.comSol &&
            hora.quando.hour >= _primeiraHora &&
            hora.quando.hour <= _ultimaHora &&
            hora.temperatura != null &&
            hora.vento != null)
          hora,
    ];
    if (comSol.isEmpty) return null;

    final tamanho = math.min(_horasDoPeriodo, comSol.length);
    var melhor = 0;
    var melhorNota = -1.0;
    for (var i = 0; i + tamanho <= comSol.length; i++) {
      var soma = 0.0;
      for (final hora in comSol.getRange(i, i + tamanho)) {
        soma += _notaDaHora(hora);
      }
      // Só troca se for mesmo melhor: num empate fica o período mais cedo.
      if (soma > melhorNota) {
        melhorNota = soma;
        melhor = i;
      }
    }
    final inicio = comSol[melhor].quando;
    return MelhorHora._(
      horas: comSol,
      inicioDoPeriodo: melhor,
      tamanhoDoPeriodo: tamanho,
      jaComecou:
          agora != null &&
          diaDe(agora) == diaDe(inicio) &&
          agora.hour == inicio.hour,
    );
  }

  /// Só as horas entre as 8h e as 20h com sol, por ordem.
  final List<HoraPrevista> horas;
  final int inicioDoPeriodo;
  final int tamanhoDoPeriodo;

  /// A primeira hora do período é a hora atual.
  final bool jaComecou;

  List<HoraPrevista> get periodo =>
      horas.sublist(inicioDoPeriodo, inicioDoPeriodo + tamanhoDoPeriodo);

  int get horaDeInicio => periodo.first.quando.hour;

  /// Hora a que o período acaba: das 12h às 15h são as horas 12, 13 e 14.
  int get horaDeFim => periodo.last.quando.hour + 1;

  double get temperaturaMedia =>
      periodo.fold(0.0, (soma, h) => soma + h.temperatura!) / tamanhoDoPeriodo;
  double get ventoMaximo => _maximo((h) => h.vento);
  double get chuvaMaxima => _maximo((h) => h.chuva);
  double get uvMaximo => _maximo((h) => h.uv);

  bool fazParteDoPeriodo(int indice) =>
      indice >= inicioDoPeriodo && indice < inicioDoPeriodo + tamanhoDoPeriodo;

  List<ContraDaPraia> get contras {
    final trovoada = periodo.any((h) => (h.codigo ?? 0) >= _codigoDeTrovoada);
    return [
      if (trovoada) ContraDaPraia.trovoada,
      if (!trovoada && chuvaMaxima >= 50) ContraDaPraia.chuva,
      if (ventoMaximo >= 30) ContraDaPraia.vento,
      if (temperaturaMedia < 18) ContraDaPraia.fresco,
      if (temperaturaMedia > 34) ContraDaPraia.calor,
    ];
  }

  bool get precisaDeProtecaoSolar => uvMaximo >= 7.5;

  double _maximo(double? Function(HoraPrevista) campo) =>
      periodo.map((h) => campo(h) ?? 0).reduce(math.max);

  /// De 0 a 100: calor 35, calma 25, tempo seco 25 e pouco UV 15.
  static double _notaDaHora(HoraPrevista hora) {
    final codigo = hora.codigo ?? 0;
    if (codigo >= _codigoDeTrovoada) return 0;
    final temperatura = hora.temperatura!;
    final calor = temperatura <= 28
        ? limitar((temperatura - 12) / 12)
        : limitar((40 - temperatura) / 12);
    final calma = 1 - limitar((hora.vento! - 10) / 30);
    var seco = 1 - limitar((hora.chuva ?? 0) / 100);
    if (codigo >= 51 && codigo <= 86) seco = math.min(seco, 0.3);
    final uv = 1 - limitar(((hora.uv ?? 0) - 5) / 6);
    return 35 * calor + 25 * calma + 25 * seco + 15 * uv;
  }
}
