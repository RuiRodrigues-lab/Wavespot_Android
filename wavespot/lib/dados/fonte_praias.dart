import 'dart:convert';

import 'package:flutter/services.dart';

import '../dominio/praia.dart';
import 'cliente_json.dart';
import 'leitor_praias.dart';

typedef ListaDePraias = ({List<Praia> praias, String versao});

/// De onde vem a lista de praias.
abstract interface class FontePraias {
  /// A lista, ou `null` se ainda for a [versaoAtual].
  Future<ListaDePraias?> ler({String? versaoAtual});
}

/// A lista que vem com a app. Funciona sem internet.
class FonteIncluida implements FontePraias {
  const FonteIncluida(this._ficheiros, {this.caminho = 'assets/praias.json'});

  final AssetBundle _ficheiros;
  final String caminho;

  @override
  Future<ListaDePraias?> ler({String? versaoAtual}) async {
    final dados = await _ficheiros.load(caminho);
    final bytes = Uint8List.sublistView(dados);
    final versao = _resumo(bytes);
    if (versao == versaoAtual) return null;
    return (praias: lerListaDePraias(utf8.decode(bytes)), versao: versao);
  }
}

/// Um ficheiro alojado por HTTPS, com o mesmo formato do que vem com a app.
class FonteHttp implements FontePraias {
  const FonteHttp(this._cliente, this._endereco);

  final ClienteJson _cliente;

  final Uri _endereco;

  @override
  Future<ListaDePraias?> ler({String? versaoAtual}) async {
    final resposta = await _cliente.pedir(
      _endereco,
      cabecalhos: {
        // Só um ETag do servidor serve aqui. O resumo calculado na app não.
        if (versaoAtual != null && versaoAtual.contains('"'))
          'If-None-Match': versaoAtual,
      },
    );
    if (resposta.statusCode == 304) return null;
    if (resposta.statusCode != 200) {
      throw FalhaDoServico('praias: HTTP ${resposta.statusCode}');
    }
    final versao = resposta.headers['etag'] ?? _resumo(resposta.bodyBytes);
    if (versao == versaoAtual) return null;
    final String json;
    try {
      json = utf8.decode(resposta.bodyBytes);
    } on FormatException {
      throw const ListaDePraiasInvalida('não é UTF-8');
    }
    return (praias: lerListaDePraias(json), versao: versao);
  }
}

/// Resumo FNV-1a de 32 bits: chega para saber se o ficheiro mudou.
String _resumo(Uint8List bytes) {
  var resumo = 0x811c9dc5;
  for (final byte in bytes) {
    resumo = ((resumo ^ byte) * 0x01000193) & 0xffffffff;
  }
  return '${bytes.length}-${resumo.toRadixString(16)}';
}
