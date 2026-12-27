import 'dart:math' as math;

import 'package:meta/meta.dart';

import 'dias.dart';
import 'numeros.dart';
import 'previsao.dart';

/// Rumo de onde vêm as ondas, por ordem a partir do norte.
enum Rumo {
  norte,
  nordeste,
  este,
  sudeste,
  sul,
  sudoeste,
  oeste,
  noroeste;

  static Rumo deGraus(double graus) => values[arredondar(graus / 45) % 8];
}

/// Classes de vento do IPMA.
enum ForcaDoVento {
  fraco,
  moderado,
  forte;

  static ForcaDoVento de(double kmh) => kmh < 15
      ? fraco
      : kmh <= 35
      ? moderado
      : forte;
}

@immutable
class HoraDeOndas {
  const HoraDeOndas({
    required this.hora,
    required this.altura,
    required this.periodo,
    required this.rumo,
    required this.vento,
  });

  final int hora;
  final double altura;
  final double periodo;
  final Rumo rumo;
  final double vento;

  ForcaDoVento get forca => ForcaDoVento.de(vento);
}

/// As ondas de um dia, hora a hora, enquanto há luz.
@immutable
class OndasDoDia {
  const OndasDoDia._(this.horas);

  /// Junta o mar com o vento de cada hora. Devolve `null` se não houver nenhuma
  /// hora com luz e com todos os valores.
  static OndasDoDia? calcular(
    PrevisaoMar mar,
    List<HoraPrevista> tempo,
    DateTime dia,
  ) {
    final ventos = {for (final hora in tempo) _hora(hora.quando): hora};
    final horas = <HoraDeOndas>[];
    for (final hora in mar.horas) {
      final noSitio = _hora(hora.instante.toUtc().add(mar.fuso));
      final vento = ventos[noSitio];
      final (altura, periodo, graus) = (
        hora.alturaDasOndas,
        hora.periodo,
        hora.graus,
      );
      if (diaDe(noSitio) != diaDe(dia) ||
          vento == null ||
          !vento.comSol ||
          vento.vento == null ||
          altura == null ||
          periodo == null ||
          graus == null) {
        continue;
      }
      horas.add(
        HoraDeOndas(
          hora: noSitio.hour,
          altura: altura,
          periodo: periodo,
          rumo: Rumo.deGraus(graus),
          vento: vento.vento!,
        ),
      );
    }
    return horas.isEmpty ? null : OndasDoDia._(horas);
  }

  static DateTime _hora(DateTime quando) =>
      DateTime.utc(quando.year, quando.month, quando.day, quando.hour);

  final List<HoraDeOndas> horas;

  double get alturaMinima => horas.map((h) => h.altura).reduce(math.min);
  double get alturaMaxima => horas.map((h) => h.altura).reduce(math.max);
  double get periodoMinimo => horas.map((h) => h.periodo).reduce(math.min);
  double get periodoMaximo => horas.map((h) => h.periodo).reduce(math.max);

  /// O rumo que aparece em mais horas. Num empate, o primeiro a partir do norte.
  Rumo get rumoMaisFrequente {
    final vezes = List.filled(Rumo.values.length, 0);
    for (final hora in horas) {
      vezes[hora.rumo.index]++;
    }
    return Rumo.values[vezes.indexOf(vezes.reduce(math.max))];
  }

  bool get ventoSempreFraco =>
      horas.every((h) => h.forca == ForcaDoVento.fraco);

  /// O maior período seguido de vento fraco, em horas de início e de fim.
  ({int inicio, int fim})? get periodoDeVentoFraco {
    ({int inicio, int fim})? maior;
    int? inicio;
    for (final hora in horas) {
      if (hora.forca != ForcaDoVento.fraco) {
        inicio = null;
        continue;
      }
      inicio ??= hora.hora;
      final fim = hora.hora + 1;
      if (maior == null || fim - inicio > maior.fim - maior.inicio) {
        maior = (inicio: inicio, fim: fim);
      }
    }
    return maior;
  }
}
