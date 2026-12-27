import 'package:meta/meta.dart';

import 'catalogo.dart';
import 'geo.dart';
import 'praia.dart';

const _tamanhoMaximoDoNome = 100;
const _tamanhoMaximoDoCodigo = 300;
const _folga = 0.05;

/// Letras que vieram estragadas do Excel (UTF-8 lido como Windows-1252) e que
/// os links partilhados antes da correção ainda trazem.
const _trocas = {
  '\u00c3\u0081': 'Á',
  '\u00c3\u008d': 'Í',
  '\u00c3\u00a0': 'à',
  '\u00c3\u201d': 'Ô',
  '\u00f0\u0178\u008f\u2013': '',
};

/// Repõe as letras estragadas. Os nomes certos ficam iguais.
String corrigirNome(String nome) {
  var certo = nome;
  _trocas.forEach((errado, letra) => certo = certo.replaceAll(errado, letra));
  return certo.trim();
}

/// O que um link partilhado diz sobre uma praia.
///
/// É texto escolhido por quem o enviou: serve só para procurar na lista e nunca
/// é mostrado.
@immutable
class LinkPraia {
  const LinkPraia({required this.nome, required this.codigo, this.coordenadas});

  factory LinkPraia.dePraia(Praia praia) => LinkPraia(
    nome: praia.nome,
    codigo: praia.placeId,
    coordenadas: praia.coordenadas,
  );

  final String nome;
  final String codigo;

  /// `null` quando o link não as traz ou não são números válidos.
  final Coordenadas? coordenadas;

  /// Lê os parâmetros do endereço. Devolve `null` se não derem para procurar.
  static LinkPraia? ler(Map<String, String> parametros) {
    final nome = corrigirNome(parametros['Nome'] ?? '');
    final codigo = (parametros['Codigo'] ?? '').trim();
    if (nome.isEmpty ||
        nome.length > _tamanhoMaximoDoNome ||
        codigo.length > _tamanhoMaximoDoCodigo) {
      return null;
    }
    final latitude = double.tryParse(parametros['Lat'] ?? '');
    final longitude = double.tryParse(parametros['Lon'] ?? '');
    final ponto = latitude == null || longitude == null
        ? null
        : Coordenadas(latitude, longitude);
    return LinkPraia(
      nome: nome,
      codigo: codigo,
      coordenadas: ponto != null && ponto.saoValidas ? ponto : null,
    );
  }

  /// A praia do link. Com coordenadas, a mais próxima delas.
  Praia? praiaEm(CatalogoPraias catalogo) {
    final ponto = coordenadas;
    Praia? escolhida;
    var menor = double.infinity;
    for (final praia in catalogo.praias) {
      if (praia.nome != nome || praia.placeId != codigo) continue;
      if (ponto == null) return praia;
      if (!ponto.pertoDe(praia.coordenadas, _folga)) continue;
      final distancia = distanciaAoQuadrado(ponto, praia.coordenadas);
      if (distancia < menor) {
        menor = distancia;
        escolhida = praia;
      }
    }
    return escolhida;
  }

  @override
  bool operator ==(Object other) =>
      other is LinkPraia &&
      other.nome == nome &&
      other.codigo == codigo &&
      other.coordenadas == coordenadas;

  @override
  int get hashCode => Object.hash(nome, codigo, coordenadas);

  Map<String, String> get parametros => {
    'Nome': nome,
    'Codigo': codigo,
    if (coordenadas case final ponto?) ...{
      'Lat': '${ponto.latitude}',
      'Lon': '${ponto.longitude}',
    },
  };

  Uri endereco(Uri base) => base.replace(
    pathSegments: [...base.pathSegments.where((s) => s != ''), 'DetalhePraia'],
    queryParameters: parametros,
  );
}
