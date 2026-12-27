import 'package:collection/collection.dart';

import 'catalogo.dart';
import 'geo.dart';
import 'guardadas.dart';
import 'numeros.dart';
import 'praia.dart';
import 'procura_nome.dart';

/// Um link maior do que isto pode ser recusado por alguns servidores.
const maximoDePraiasNoLink = 200;

const _versao = '1';
const _tamanhoPorPraia = 10;
const _folga = 0.0006;
final _formato = RegExp(r'^1[0-9a-z]{2}([0-9a-z]{10})+$');

String _base36(int valor, int casas) {
  final texto = valor.toRadixString(36).padLeft(casas, '0');
  return texto.substring(texto.length - casas);
}

/// Dois caracteres que resumem o nome, para distinguir praias no mesmo sítio.
///
/// Conta unidades UTF-16, como o original. Os nomes da lista já estão em NFC.
String conferenciaDoNome(String nome) {
  var soma = 0;
  for (final unidade in nome.trim().codeUnits) {
    soma = (soma * 31 + unidade) % 1296;
  }
  return _base36(soma, 2);
}

/// Escreve as favoritas no formato do link:
/// `1`, o total em 2 letras, e 10 letras por praia.
String codificarFavoritas(List<Favorita> favoritas) {
  final levadas = favoritas.take(maximoDePraiasNoLink).toList();
  final texto = StringBuffer(_versao)..write(_base36(levadas.length, 2));
  for (final favorita in levadas) {
    texto
      ..write(_base36(arredondar(favorita.coordenadas.latitude * 10000), 4))
      ..write(_base36(arredondar(-favorita.coordenadas.longitude * 10000), 4))
      ..write(conferenciaDoNome(favorita.nome));
  }
  return texto.toString();
}

Uri enderecoDasFavoritas(Uri base, List<Favorita> favoritas) => base.replace(
  pathSegments: [...base.pathSegments.where((s) => s != ''), 'Favoritos'],
  queryParameters: {'Lista': codificarFavoritas(favoritas)},
);

typedef PraiaRecebida = ({Praia praia, bool jaFavorita});

/// O que se conseguiu ler de uma lista recebida por link.
sealed class ListaRecebida {
  const ListaRecebida();
}

/// O link está incompleto, é de outra versão ou não tem nenhuma praia conhecida.
class ListaInvalida extends ListaRecebida {
  const ListaInvalida();
}

class ListaReconhecida extends ListaRecebida {
  const ListaReconhecida({required this.praias, required this.desconhecidas});

  /// Por ordem alfabética e sem repetidas.
  final List<PraiaRecebida> praias;

  /// Quantas praias do link já não existem na lista.
  final int desconhecidas;

  Iterable<Praia> get novas =>
      praias.where((p) => !p.jaFavorita).map((p) => p.praia);
}

/// Lê o texto de um link e reconhece as praias.
ListaRecebida lerListaRecebida(
  String texto, {
  required CatalogoPraias catalogo,
  required List<Favorita> favoritas,
}) {
  final lista = texto.trim().toLowerCase();
  if (!_formato.hasMatch(lista) ||
      lista.length !=
          3 + _tamanhoPorPraia * int.parse(lista.substring(1, 3), radix: 36)) {
    return const ListaInvalida();
  }
  final reconhecidas = <int, Praia>{};
  var desconhecidas = 0;
  for (var i = 3; i < lista.length; i += _tamanhoPorPraia) {
    final praia = _reconhecer(
      lista.substring(i, i + _tamanhoPorPraia),
      catalogo,
    );
    if (praia == null) {
      desconhecidas++;
    } else {
      reconhecidas[praia.id] = praia;
    }
  }
  if (reconhecidas.isEmpty) return const ListaInvalida();
  final praias = reconhecidas.values.toList();
  mergeSort(praias, compare: (a, b) => compararNomes(a.nome, b.nome));
  return ListaReconhecida(
    praias: [
      for (final praia in praias)
        (praia: praia, jaFavorita: favoritas.any((f) => f.ehDe(praia))),
    ],
    desconhecidas: desconhecidas,
  );
}

/// Duas praias podem estar quase no mesmo sítio: decide o nome. Com uma só, o
/// nome pode ter sido corrigido entretanto e não conta.
Praia? _reconhecer(String parte, CatalogoPraias catalogo) {
  final ponto = Coordenadas(
    int.parse(parte.substring(0, 4), radix: 36) / 10000,
    -int.parse(parte.substring(4, 8), radix: 36) / 10000,
  );
  final vizinhas = [
    for (final praia in catalogo.praias)
      if (praia.coordenadas.pertoDe(ponto, _folga)) praia,
  ];
  final conferencia = parte.substring(8);
  for (final praia in vizinhas) {
    if (conferenciaDoNome(praia.nome) == conferencia) return praia;
  }
  return vizinhas.length == 1 ? vizinhas.single : null;
}
