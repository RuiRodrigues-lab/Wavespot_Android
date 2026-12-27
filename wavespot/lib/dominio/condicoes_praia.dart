import 'package:meta/meta.dart';

import 'mares.dart';
import 'melhor_hora.dart';
import 'ondas.dart';
import 'previsao.dart';

/// O tempo e o mar de uma praia, já com tudo o que o detalhe mostra.
@immutable
class CondicoesPraia {
  const CondicoesPraia._({
    required this.lidasEm,
    required this.tempo,
    required this.mar,
    required this.horasDeHoje,
    required this.horasDeAmanha,
    required this.ondasDeHoje,
    required this.ondasDeAmanha,
    required this.mareCheia,
    required this.mareVazia,
  });

  /// Junta as respostas dos serviços. [mar] é `null` numa praia fluvial ou
  /// quando o serviço do mar não responde: nesse caso mostra-se só o tempo.
  factory CondicoesPraia.calcular(
    PrevisaoTempo tempo,
    PrevisaoMar? mar,
    DateTime agora,
  ) {
    MelhorHora? horas(int dia) => dia < tempo.dias.length
        ? MelhorHora.calcular(
            tempo.horas,
            tempo.dias[dia].data,
            agora: tempo.quando,
          )
        : null;
    OndasDoDia? ondas(int dia) => mar != null && dia < tempo.dias.length
        ? OndasDoDia.calcular(mar, tempo.horas, tempo.dias[dia].data)
        : null;
    return CondicoesPraia._(
      lidasEm: agora,
      tempo: tempo,
      mar: mar,
      horasDeHoje: horas(0),
      horasDeAmanha: horas(1),
      ondasDeHoje: ondas(0),
      ondasDeAmanha: ondas(1),
      mareCheia: mar == null ? null : proximaMare(mar, TipoDeMare.cheia, agora),
      mareVazia: mar == null ? null : proximaMare(mar, TipoDeMare.vazia, agora),
    );
  }

  /// Hora do telefone. O tempo de outro dia não se mostra.
  final DateTime lidasEm;
  final PrevisaoTempo tempo;
  final PrevisaoMar? mar;
  final MelhorHora? horasDeHoje;
  final MelhorHora? horasDeAmanha;
  final OndasDoDia? ondasDeHoje;
  final OndasDoDia? ondasDeAmanha;
  final Mare? mareCheia;
  final Mare? mareVazia;

  DiaPrevisto? get hoje => tempo.dias.isEmpty ? null : tempo.dias.first;
}
