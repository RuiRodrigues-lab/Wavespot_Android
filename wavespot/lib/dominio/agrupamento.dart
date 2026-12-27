import 'dart:math';

/// Distância, em píxeis, a partir da qual dois marcadores deixam de se tapar.
const distanciaParaAgrupar = 44.0;

/// Com este zoom ou mais, cada praia aparece sozinha.
const zoomSemGrupos = 17;

/// Itens cujos marcadores ficariam uns em cima dos outros.
class Grupo<T> {
  Grupo(this.posicao, T primeiro) : itens = [primeiro];

  /// Posição do primeiro item, que é onde o círculo é desenhado.
  final Point<double> posicao;
  final List<T> itens;
}

/// Junta cada item ao primeiro grupo a menos de [distancia] píxeis.
List<Grupo<T>> agruparPorDistancia<T>(
  Iterable<T> itens,
  Point<double> Function(T item) posicaoDe, {
  double distancia = distanciaParaAgrupar,
}) {
  final grupos = <Grupo<T>>[];
  for (final item in itens) {
    final posicao = posicaoDe(item);
    var junto = false;
    for (final grupo in grupos) {
      if (grupo.posicao.distanceTo(posicao) < distancia) {
        grupo.itens.add(item);
        junto = true;
        break;
      }
    }
    if (!junto) grupos.add(Grupo(posicao, item));
  }
  return grupos;
}
