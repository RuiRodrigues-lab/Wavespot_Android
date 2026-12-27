import 'package:meta/meta.dart';

import 'ceu.dart';

// As horas do sítio vêm do serviço sem fuso, já na hora local da praia. Aqui
// ficam num DateTime em UTC só para ninguém as converter para a hora do
// telefone: `2026-12-27T18:00` na praia é `DateTime.utc(2026, 12, 27, 18)`.

/// Temperatura, vento e céu num sítio: agora ou o pior de um dia.
@immutable
class CondicoesTempo {
  const CondicoesTempo({
    required this.temperatura,
    required this.vento,
    this.ceu,
  });

  final double temperatura;
  final double vento;
  final EstadoCeu? ceu;
}

@immutable
class DiaPrevisto {
  const DiaPrevisto({
    required this.data,
    this.ceu,
    this.maxima,
    this.minima,
    this.vento,
    this.uv,
    this.nascerDoSol,
    this.porDoSol,
  });

  final DateTime data;
  final EstadoCeu? ceu;
  final double? maxima;
  final double? minima;
  final double? vento;
  final double? uv;
  final DateTime? nascerDoSol;
  final DateTime? porDoSol;
}

@immutable
class HoraPrevista {
  const HoraPrevista({
    required this.quando,
    required this.comSol,
    this.temperatura,
    this.vento,
    this.chuva,
    this.uv,
    this.codigo,
  });

  /// Hora do sítio.
  final DateTime quando;
  final bool comSol;
  final double? temperatura;
  final double? vento;

  /// Probabilidade de chuva, em percentagem.
  final double? chuva;
  final double? uv;
  final int? codigo;
}

/// Tudo o que o serviço do tempo diz sobre uma praia.
@immutable
class PrevisaoTempo {
  const PrevisaoTempo({
    required this.dias,
    required this.horas,
    required this.temperatura,
    this.quando,
    this.vento,
    this.ceu,
  });

  /// Hora do sítio a que se refere o tempo de agora.
  final DateTime? quando;
  final double temperatura;
  final double? vento;
  final EstadoCeu? ceu;
  final List<DiaPrevisto> dias;
  final List<HoraPrevista> horas;
}

@immutable
class HoraDoMar {
  const HoraDoMar({
    required this.instante,
    this.nivel,
    this.alturaDasOndas,
    this.periodo,
    this.graus,
  });

  /// Instante em UTC. Ao contrário do tempo, o mar vem em segundos.
  final DateTime instante;

  /// Altura do mar, em metros, em relação ao nível médio.
  final double? nivel;
  final double? alturaDasOndas;
  final double? periodo;

  /// De onde vêm as ondas, em graus.
  final double? graus;
}

@immutable
class PrevisaoMar {
  const PrevisaoMar({
    required this.horas,
    required this.fuso,
    this.alturaDasOndas,
    this.temperaturaDaAgua,
  });

  final List<HoraDoMar> horas;

  /// Diferença da hora do sítio para UTC.
  final Duration fuso;
  final double? alturaDasOndas;
  final double? temperaturaDaAgua;
}
