import 'dart:ui';

/// Línguas da app. Cada nome aparece sempre na própria língua.
enum Lingua {
  portugues('pt-PT', 'Português', Locale('pt', 'PT')),
  ingles('en-GB', 'English', Locale('en', 'GB')),
  espanhol('es-ES', 'Español', Locale('es', 'ES'));

  const Lingua(this.codigo, this.nome, this.locale);

  final String codigo;
  final String nome;
  final Locale locale;

  /// A língua com este código, ou português se não for nenhuma das três.
  static Lingua deCodigo(String? codigo) => values.firstWhere(
    (lingua) => lingua.codigo == codigo,
    orElse: () => portugues,
  );
}
