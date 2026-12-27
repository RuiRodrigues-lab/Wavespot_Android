import 'package:collection/collection.dart';

import 'geo.dart';
import 'praia.dart';

/// Votos a partir dos quais uma praia é muito procurada.
const _votosDePraiaCheia = 2000;

/// Raio, em km, em que uma praia muito procurada tira o sossego às outras.
const _raioDePraiaCheia = 0.5;

/// Uma versão da lista de praias, com o que depende da lista inteira.
class CatalogoPraias {
  CatalogoPraias(Iterable<Praia> praias) : praias = List.unmodifiable(praias);

  final List<Praia> praias;

  late final Map<int, Praia> _porId = {for (final p in praias) p.id: p};
  late final Set<int> _tranquilas = _calcularTranquilas();

  bool get vazio => praias.isEmpty;
  int get porConfirmar => praias.where((p) => p.porConfirmar).length;

  Praia? porId(int id) => _porId[id];

  /// Boa água, boa avaliação, poucos votos e nenhuma praia cheia ao lado.
  bool ehTranquila(Praia praia) => _tranquilas.contains(praia.id);

  /// As [maximo] praias mais perto de [praia], até [raioKm].
  List<Praia> pertoDe(Praia praia, {int maximo = 5, double raioKm = 50}) {
    final comDistancia = [
      for (final outra in praias)
        if (outra.id != praia.id)
          (outra, distanciaAoQuadrado(outra.coordenadas, praia.coordenadas)),
    ].where((par) => par.$2 <= raioKm * raioKm).toList();
    mergeSort(comDistancia, compare: (a, b) => a.$2.compareTo(b.$2));
    return [for (final (outra, _) in comDistancia.take(maximo)) outra];
  }

  bool temAsMesmasPraias(CatalogoPraias outro) =>
      const ListEquality<Praia>().equals(praias, outro.praias);

  Set<int> _calcularTranquilas() {
    final cheias = praias.where((p) => p.votos > _votosDePraiaCheia).toList();
    return {
      for (final praia in praias)
        if (_podeSerTranquila(praia) &&
            !cheias.any(
              (cheia) =>
                  distanciaAoQuadrado(cheia.coordenadas, praia.coordenadas) <=
                  _raioDePraiaCheia * _raioDePraiaCheia,
            ))
          praia.id,
    };
  }

  static bool _podeSerTranquila(Praia praia) =>
      !praia.porConfirmar &&
      (praia.classe == ClasseAgua.excelente ||
          praia.classe == ClasseAgua.boa) &&
      praia.rating >= 4.4 &&
      praia.votos >= 20 &&
      praia.votos <= 500;
}
