import 'package:collection/collection.dart';

import 'praia.dart';

const letrasMinimasParaProcurar = 2;

/// O Dart não tem `normalize`: esta tabela cobre as letras latinas acentuadas.
const _semAcento = {
  'á': 'a', 'à': 'a', 'â': 'a', 'ã': 'a', 'ä': 'a', 'å': 'a', //
  'é': 'e', 'è': 'e', 'ê': 'e', 'ë': 'e', //
  'í': 'i', 'ì': 'i', 'î': 'i', 'ï': 'i', //
  'ó': 'o', 'ò': 'o', 'ô': 'o', 'õ': 'o', 'ö': 'o', //
  'ú': 'u', 'ù': 'u', 'û': 'u', 'ü': 'u', //
  'ç': 'c', 'ñ': 'n', 'ý': 'y', 'ÿ': 'y',
};

final _marcasSoltas = RegExp('[\u0300-\u036f]');
final _espacos = RegExp(r'\s+');

/// O texto em minúsculas e sem acentos, para comparar.
String simplificar(String texto) {
  final resultado = StringBuffer();
  for (final letra
      in texto.toLowerCase().replaceAll(_marcasSoltas, '').split('')) {
    resultado.write(_semAcento[letra] ?? letra);
  }
  return resultado.toString();
}

/// Ordem alfabética portuguesa: os acentos e as maiúsculas não contam.
int compararNomes(String a, String b) {
  final semAcentos = simplificar(a).compareTo(simplificar(b));
  return semAcentos != 0 ? semAcentos : a.compareTo(b);
}

/// Se há letras suficientes para procurar.
bool daParaProcurar(String texto) =>
    texto.trim().length >= letrasMinimasParaProcurar;

/// Praias cujo nome tem todas as palavras de [texto], por qualquer ordem.
List<Praia> procurarPorNome(Iterable<Praia> praias, String texto) {
  if (!daParaProcurar(texto)) return const [];
  final palavras = simplificar(texto.trim()).split(_espacos);
  final encontradas = [
    for (final praia in praias)
      if (palavras.every(simplificar(praia.nome).contains)) praia,
  ];
  mergeSort(encontradas, compare: (a, b) => compararNomes(a.nome, b.nome));
  return encontradas;
}
