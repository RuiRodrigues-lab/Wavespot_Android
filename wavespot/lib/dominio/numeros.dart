/// Arredonda como o `Math.round` do JavaScript: -2,5 dá -2 e não -3.
///
/// Os resultados esperados dos testes vêm dos scripts originais, por isso as
/// temperaturas negativas têm de arredondar da mesma maneira.
int arredondar(double valor) => (valor + 0.5).floor();

/// Arredonda a [casas] decimais, com a mesma regra de [arredondar].
double arredondarCasas(double valor, int casas) {
  var potencia = 1;
  for (var i = 0; i < casas; i++) {
    potencia *= 10;
  }
  return arredondar(valor * potencia) / potencia;
}

/// Prende [valor] entre 0 e 1.
double limitar(double valor) => valor.clamp(0.0, 1.0);
