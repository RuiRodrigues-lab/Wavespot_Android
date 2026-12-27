import 'package:meta/meta.dart';

import 'geo.dart';

/// O sítio à volta do qual se procura: a posição da pessoa ou uma localidade.
@immutable
class CentroPesquisa {
  const CentroPesquisa(this.ponto, {this.localidade, this.regiao = ''});

  final Coordenadas ponto;

  /// `null` quando é a posição da pessoa.
  final String? localidade;
  final String regiao;

  @override
  bool operator ==(Object other) =>
      other is CentroPesquisa &&
      other.ponto == ponto &&
      other.localidade == localidade &&
      other.regiao == regiao;

  @override
  int get hashCode => Object.hash(ponto, localidade, regiao);
}

/// O que o mapa dos resultados estava a mostrar.
@immutable
class VistaDoMapa {
  const VistaDoMapa(this.centro, this.zoom);

  final Coordenadas centro;
  final double zoom;

  @override
  bool operator ==(Object other) =>
      other is VistaDoMapa && other.centro == centro && other.zoom == zoom;

  @override
  int get hashCode => Object.hash(centro, zoom);
}

/// Uma pesquisa que se pode repor quando o sistema fechou a app entretanto.
@immutable
class SessaoPesquisa {
  const SessaoPesquisa({
    required this.guardadaEm,
    required this.centro,
    this.verMapa = false,
    this.vista,
    this.diaDasSugestoes,
  });

  static const validade = Duration(minutes: 30);

  final DateTime guardadaEm;
  final CentroPesquisa centro;
  final bool verMapa;
  final VistaDoMapa? vista;
  final DateTime? diaDasSugestoes;

  bool valida(DateTime agora) {
    final passou = agora.difference(guardadaEm);
    return !passou.isNegative && passou < validade;
  }
}
