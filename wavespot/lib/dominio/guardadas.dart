import 'package:meta/meta.dart';

import 'catalogo.dart';
import 'geo.dart';
import 'praia.dart';

const tamanhoMaximoDaNota = 500;

const _folgaFavorita = 0.0005; // cerca de 50 m
const _folgaVisita = 0.05; // cerca de 5 km

/// Uma praia favorita, com o que é preciso para a mostrar mesmo que deixe de
/// estar na lista.
@immutable
class Favorita {
  const Favorita({
    required this.nome,
    required this.coordenadas,
    required this.tipo,
    required this.rating,
    required this.votos,
    required this.beachScore,
    this.id,
  });

  factory Favorita.dePraia(Praia praia, {int? id}) => Favorita(
    id: id,
    nome: praia.nome,
    coordenadas: praia.coordenadas,
    tipo: praia.tipo,
    rating: praia.rating,
    votos: praia.votos,
    beachScore: praia.beachScore,
  );

  /// Registo no telefone. `null` antes de ser guardada.
  final int? id;
  final String nome;
  final Coordenadas coordenadas;
  final TipoPraia tipo;
  final double rating;
  final int votos;
  final double beachScore;

  /// Reconhece a praia pelo nome e pelo sítio, porque o Id dela muda.
  bool ehDe(Praia praia) =>
      nome == praia.nome &&
      coordenadas.pertoDe(praia.coordenadas, _folgaFavorita);

  /// Se é a mesma praia que [outra], pela mesma regra.
  bool ehAMesmaQue(Favorita outra) =>
      nome == outra.nome &&
      coordenadas.pertoDe(outra.coordenadas, _folgaFavorita);

  /// A praia da lista, ou `null` se já lá não estiver.
  Praia? praiaEm(CatalogoPraias catalogo) {
    for (final praia in catalogo.praias) {
      if (ehDe(praia)) return praia;
    }
    return null;
  }

  @override
  bool operator ==(Object other) =>
      other is Favorita &&
      other.id == id &&
      other.nome == nome &&
      other.coordenadas == coordenadas &&
      other.tipo == tipo &&
      other.rating == rating &&
      other.votos == votos &&
      other.beachScore == beachScore;

  @override
  int get hashCode => Object.hash(id, nome, coordenadas);
}

/// Uma visita a uma praia, com a data e uma nota.
@immutable
class Visita {
  const Visita({
    required this.nome,
    required this.placeId,
    required this.coordenadas,
    required this.tipo,
    required this.data,
    this.nota = '',
    this.id,
  });

  factory Visita.aPraia(
    Praia praia, {
    required DateTime data,
    String nota = '',
    int? id,
  }) => Visita(
    id: id,
    nome: praia.nome,
    placeId: praia.placeId,
    coordenadas: praia.coordenadas,
    tipo: praia.tipo,
    data: data,
    nota: nota,
  );

  final int? id;
  final String nome;
  final String placeId;
  final Coordenadas coordenadas;
  final TipoPraia tipo;

  /// Só o dia: ver `diaDe`.
  final DateTime data;
  final String nota;

  /// Há praias diferentes com o mesmo nome e o mesmo código: conta o sítio.
  bool ehA(Praia praia) =>
      nome == praia.nome &&
      placeId == praia.placeId &&
      coordenadas.pertoDe(praia.coordenadas, _folgaVisita);

  /// A praia visitada. Se houver várias iguais, a mais próxima da visita.
  Praia? praiaEm(CatalogoPraias catalogo) {
    Praia? maisProxima;
    var menor = double.infinity;
    for (final praia in catalogo.praias) {
      if (praia.nome != nome || praia.placeId != placeId) continue;
      final distancia = distanciaAoQuadrado(praia.coordenadas, coordenadas);
      if (distancia < menor) {
        menor = distancia;
        maisProxima = praia;
      }
    }
    return maisProxima;
  }

  @override
  bool operator ==(Object other) =>
      other is Visita &&
      other.id == id &&
      other.nome == nome &&
      other.placeId == placeId &&
      other.coordenadas == coordenadas &&
      other.tipo == tipo &&
      other.data == data &&
      other.nota == nota;

  @override
  int get hashCode => Object.hash(id, nome, placeId, data, nota);
}
