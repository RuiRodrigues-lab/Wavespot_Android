import 'dart:convert';

import '../dominio/geo.dart';
import '../dominio/praia.dart';
import 'leitura_json.dart';

/// A lista de praias não serve: nada dela pode ser guardado.
class ListaDePraiasInvalida implements Exception {
  const ListaDePraiasInvalida(this.motivo);

  final String motivo;

  @override
  String toString() => 'ListaDePraiasInvalida: $motivo';
}

/// Lê `praias.json`. Uma só praia inválida recusa a lista inteira, para nunca
/// trocar dados bons por uma lista cortada a meio.
List<Praia> lerListaDePraias(String json) {
  final Object? dados;
  try {
    dados = jsonDecode(json);
  } on FormatException {
    throw const ListaDePraiasInvalida('não é JSON');
  }
  if (dados is! List || dados.isEmpty) {
    throw const ListaDePraiasInvalida('lista vazia');
  }
  final ids = <int>{};
  return [
    for (final linha in dados.map(objeto))
      if (_lerPraia(linha) case final praia)
        ids.add(praia.id)
            ? praia
            : throw ListaDePraiasInvalida('Id repetido: ${praia.id}'),
  ];
}

Praia _lerPraia(Json linha) {
  final id = inteiro(linha['id']);
  final nome = texto(linha['nome']);
  final coordenadas = Coordenadas(
    decimal(linha['latitude']) ?? 0,
    decimal(linha['longitude']) ?? 0,
  );
  if (id == null || nome.isEmpty || !coordenadas.saoValidas) {
    throw ListaDePraiasInvalida('praia sem Id, nome ou coordenadas: $id');
  }
  return Praia(
    id: id,
    nome: nome,
    coordenadas: coordenadas,
    tipo: decimal(linha['fluvial']) == 1 ? TipoPraia.fluvial : TipoPraia.mar,
    classeDeQualidade: texto(linha['classeDeQualidade']),
    rating: decimal(linha['rating']) ?? 0,
    votos: inteiro(linha['userRatingsTotal']) ?? 0,
    placeId: texto(linha['placeId']),
    beachScore: decimal(linha['beachScore']) ?? 0,
    porConfirmar: linha['porConfirmar'] == true,
  );
}
