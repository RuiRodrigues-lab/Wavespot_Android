import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

/// Um serviço não respondeu, respondeu com erro ou com algo que não se percebe.
///
/// Nunca é mostrada: cada ecrã diz o que falta por palavras suas.
class FalhaDoServico implements Exception {
  const FalhaDoServico(this.motivo);

  final String motivo;

  @override
  String toString() => 'FalhaDoServico: $motivo';
}

/// Lê JSON por HTTPS, com um limite de tempo e um só tipo de erro.
class ClienteJson {
  const ClienteJson(this._http, {this.limite = const Duration(seconds: 8)});

  final http.Client _http;
  final Duration limite;

  Future<http.Response> pedir(
    Uri endereco, {
    Map<String, String>? cabecalhos,
  }) async {
    try {
      return await _http.get(endereco, headers: cabecalhos).timeout(limite);
    } on Exception catch (erro) {
      throw FalhaDoServico('${endereco.host}: ${erro.runtimeType}');
    }
  }

  Future<Object?> ler(Uri endereco) async {
    final resposta = await pedir(endereco);
    if (resposta.statusCode != 200) {
      throw FalhaDoServico('${endereco.host}: HTTP ${resposta.statusCode}');
    }
    return descodificar(resposta);
  }

  /// Lê sempre como UTF-8: sem charset no cabeçalho, o `http` usaria latin1.
  static Object? descodificar(http.Response resposta) {
    try {
      return jsonDecode(utf8.decode(resposta.bodyBytes));
    } on FormatException {
      throw const FalhaDoServico('JSON inválido');
    }
  }
}
