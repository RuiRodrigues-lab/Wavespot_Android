import 'package:collection/collection.dart';
import 'package:meta/meta.dart';

import 'catalogo.dart';
import 'geo.dart';
import 'numeros.dart';
import 'praia.dart';

const raioMinimoKm = 1;
const raioMaximoKm = 80;
const raioPorOmissaoKm = 40;

/// Mar e fluvial excluem-se um ao outro, por isso são um só valor.
enum FiltroTipo { todas, mar, fluvial }

enum Ordem { distancia, beachScore, avaliacao }

@immutable
class CriteriosPesquisa {
  const CriteriosPesquisa({
    this.raioKm = raioPorOmissaoKm,
    this.tipo = FiltroTipo.todas,
    this.aguaExcelente = false,
    this.aguaBoa = false,
    this.soTranquilas = false,
  });

  final int raioKm;
  final FiltroTipo tipo;

  /// Só água Excelente.
  final bool aguaExcelente;

  /// Água Boa ou Excelente. Vale mais do que [aguaExcelente].
  final bool aguaBoa;
  final bool soTranquilas;

  bool get temFiltros =>
      tipo != FiltroTipo.todas || aguaExcelente || aguaBoa || soTranquilas;

  CriteriosPesquisa get semFiltros => CriteriosPesquisa(raioKm: raioKm);

  CriteriosPesquisa copyWith({
    int? raioKm,
    FiltroTipo? tipo,
    bool? aguaExcelente,
    bool? aguaBoa,
    bool? soTranquilas,
  }) => CriteriosPesquisa(
    raioKm: raioKm ?? this.raioKm,
    tipo: tipo ?? this.tipo,
    aguaExcelente: aguaExcelente ?? this.aguaExcelente,
    aguaBoa: aguaBoa ?? this.aguaBoa,
    soTranquilas: soTranquilas ?? this.soTranquilas,
  );

  bool _aceita(Praia praia, CatalogoPraias catalogo) {
    final tipoCerto = switch (tipo) {
      FiltroTipo.todas => true,
      FiltroTipo.mar => praia.mar,
      FiltroTipo.fluvial => praia.fluvial,
    };
    if (!tipoCerto) return false;
    final classe = praia.classe;
    if (aguaBoa) {
      if (classe != ClasseAgua.boa && classe != ClasseAgua.excelente) {
        return false;
      }
    } else if (aguaExcelente && classe != ClasseAgua.excelente) {
      return false;
    }
    return !soTranquilas || catalogo.ehTranquila(praia);
  }

  @override
  bool operator ==(Object other) =>
      other is CriteriosPesquisa &&
      other.raioKm == raioKm &&
      other.tipo == tipo &&
      other.aguaExcelente == aguaExcelente &&
      other.aguaBoa == aguaBoa &&
      other.soTranquilas == soTranquilas;

  @override
  int get hashCode =>
      Object.hash(raioKm, tipo, aguaExcelente, aguaBoa, soTranquilas);
}

/// Uma praia encontrada, com o que depende de onde se procurou.
@immutable
class PraiaEncontrada {
  const PraiaEncontrada({
    required this.praia,
    required this.distanciaKm,
    required this.tranquila,
  });

  final Praia praia;

  /// Distância ao centro da pesquisa, arredondada a 3 casas.
  final double distanciaKm;
  final bool tranquila;

  @override
  bool operator ==(Object other) =>
      other is PraiaEncontrada &&
      other.praia == praia &&
      other.distanciaKm == distanciaKm &&
      other.tranquila == tranquila;

  @override
  int get hashCode => Object.hash(praia, distanciaKm, tranquila);
}

/// As praias que cumprem os [criterios] à volta de [centro], por [ordem].
List<PraiaEncontrada> pesquisar(
  CatalogoPraias catalogo,
  Coordenadas centro,
  CriteriosPesquisa criterios, {
  Ordem ordem = Ordem.distancia,
}) {
  final encontradas = <PraiaEncontrada>[];
  for (final praia in catalogo.praias) {
    if (!criterios._aceita(praia, catalogo)) continue;
    final distancia = arredondarCasas(
      distanciaKm(praia.coordenadas, centro),
      3,
    );
    if (distancia > criterios.raioKm) continue;
    encontradas.add(
      PraiaEncontrada(
        praia: praia,
        distanciaKm: distancia,
        tranquila: catalogo.ehTranquila(praia),
      ),
    );
  }
  return ordenar(encontradas, ordem, centro);
}

/// Ordena sem trocar os empates: primeiro [ordem], depois a distância e por
/// fim o BeachScore, do maior para o menor.
List<PraiaEncontrada> ordenar(
  List<PraiaEncontrada> praias,
  Ordem ordem,
  Coordenadas centro,
) {
  final linhas = [
    for (final encontrada in praias)
      (
        encontrada: encontrada,
        chave: _chaveDeOrdem(encontrada.praia, ordem),
        distancia: distanciaAoQuadrado(encontrada.praia.coordenadas, centro),
      ),
  ];
  mergeSort(
    linhas,
    compare: (a, b) {
      final porChave = a.chave.compareTo(b.chave);
      if (porChave != 0) return porChave;
      final porDistancia = a.distancia.compareTo(b.distancia);
      if (porDistancia != 0) return porDistancia;
      return b.encontrada.praia.beachScore.compareTo(
        a.encontrada.praia.beachScore,
      );
    },
  );
  return [for (final linha in linhas) linha.encontrada];
}

/// As por confirmar vão para o fim e, por avaliação, as com menos de 20 votos
/// ficam atrás das outras.
double _chaveDeOrdem(Praia praia, Ordem ordem) {
  final duvida = praia.porConfirmar ? 1000.0 : 0.0;
  return switch (ordem) {
    Ordem.distancia => 0,
    Ordem.beachScore => duvida - praia.beachScore,
    Ordem.avaliacao => duvida + (praia.votos < 20 ? 100 : 0) - praia.rating,
  };
}
