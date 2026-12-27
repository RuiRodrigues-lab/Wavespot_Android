import 'package:meta/meta.dart';

import 'geo.dart';

enum TipoPraia { mar, fluvial }

/// Classificação oficial da água. O texto guardado é sempre o português.
enum ClasseAgua {
  excelente('Excelente'),
  boa('Boa'),
  aceitavel('Aceitável'),
  ma('Má'),
  destaEpoca('Identificada apenas nesta Época balnear'),
  naoIdentificada('Não identificada'),
  semDados('');

  const ClasseAgua(this.texto);

  final String texto;

  /// A classe com este texto, ou `null` se for uma que a app ainda não conhece.
  static ClasseAgua? deTexto(String texto) {
    for (final classe in values) {
      if (classe.texto == texto) return classe;
    }
    return null;
  }
}

@immutable
class Praia {
  const Praia({
    required this.id,
    required this.nome,
    required this.coordenadas,
    required this.tipo,
    required this.classeDeQualidade,
    required this.rating,
    required this.votos,
    required this.placeId,
    required this.beachScore,
    required this.porConfirmar,
  });

  /// Só serve dentro de uma versão da lista: nunca guardar nas favoritas.
  final int id;
  final String nome;
  final Coordenadas coordenadas;
  final TipoPraia tipo;

  /// Texto em português, tal como veio dos dados. Traduz-se só ao mostrar.
  final String classeDeQualidade;
  final double rating;
  final int votos;

  /// Código do Google. Nem sempre é único.
  final String placeId;
  final double beachScore;

  /// A avaliação e o BeachScore podem ser de outra praia com o mesmo código.
  final bool porConfirmar;

  bool get fluvial => tipo == TipoPraia.fluvial;
  bool get mar => tipo == TipoPraia.mar;
  ClasseAgua? get classe => ClasseAgua.deTexto(classeDeQualidade);

  @override
  bool operator ==(Object other) =>
      other is Praia &&
      other.id == id &&
      other.nome == nome &&
      other.coordenadas == coordenadas &&
      other.tipo == tipo &&
      other.classeDeQualidade == classeDeQualidade &&
      other.rating == rating &&
      other.votos == votos &&
      other.placeId == placeId &&
      other.beachScore == beachScore &&
      other.porConfirmar == porConfirmar;

  @override
  int get hashCode => Object.hash(id, nome, coordenadas);

  @override
  String toString() => 'Praia($id, $nome)';
}
