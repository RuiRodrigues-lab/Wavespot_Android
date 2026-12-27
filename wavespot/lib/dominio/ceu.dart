/// Estado do céu, a partir dos códigos WMO, com a nota para as sugestões.
enum EstadoCeu {
  limpo(1),
  poucoNublado(1),
  parcialmenteNublado(0.85),
  encoberto(0.5),
  nevoeiro(0.3),
  chuvisco(0.1),
  chuva(-0.5),
  neve(-0.5),
  aguaceiros(-0.5),
  trovoada(-1);

  const EstadoCeu(this.nota);

  /// Quanto soma a uma sugestão: 1 com bom tempo, negativa com chuva.
  final double nota;

  static const notaDesconhecido = 0.5;

  /// O estado para um código WMO, ou `null` se for desconhecido.
  static EstadoCeu? deCodigo(int? codigo) => switch (codigo) {
    null => null,
    0 => limpo,
    1 => poucoNublado,
    2 => parcialmenteNublado,
    3 => encoberto,
    45 || 48 => nevoeiro,
    >= 51 && <= 57 => chuvisco,
    >= 61 && <= 67 => chuva,
    >= 71 && <= 77 || 85 || 86 => neve,
    >= 80 && <= 82 => aguaceiros,
    >= 95 => trovoada,
    _ => null,
  };
}

enum NivelUv {
  baixo,
  moderado,
  elevado,
  muitoElevado,
  extremo;

  /// O nível de um índice já arredondado.
  static NivelUv de(int indice) => switch (indice) {
    <= 2 => baixo,
    <= 5 => moderado,
    <= 7 => elevado,
    <= 10 => muitoElevado,
    _ => extremo,
  };
}
