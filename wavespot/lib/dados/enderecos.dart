import '../configuracao.dart';
import 'cliente_json.dart';
import 'leitura_json.dart';
import 'preferencias.dart';

/// Endereços que podem mudar sem uma versão nova da app.
///
/// Valem os que vieram ao compilar até haver um ficheiro de configuração, com
/// este formato: `{"praias": "https://…", "mosaicos": "https://…/{z}/{x}/{y}.png"}`.
class Enderecos {
  const Enderecos(
    this._preferencias,
    this._cliente, {
    this.urlConfiguracao = Configuracao.urlConfiguracao,
    this.urlPraias = Configuracao.urlPraias,
    this.urlMosaicos = Configuracao.urlMosaicos,
  });

  final Preferencias _preferencias;
  final ClienteJson _cliente;
  final String urlConfiguracao;
  final String urlPraias;
  final String urlMosaicos;

  /// `null` enquanto não houver onde alojar a lista.
  Uri? get praias {
    final endereco = _https(_preferencias.configuracaoRemota['praias']);
    return endereco ?? _https(urlPraias);
  }

  String get mosaicos {
    final modelo = texto(_preferencias.configuracaoRemota['mosaicos']);
    return _modeloValido(modelo) ? modelo : urlMosaicos;
  }

  /// Procura uma configuração nova. Se falhar, continua a valer a anterior.
  Future<void> atualizar() async {
    final endereco = _https(urlConfiguracao);
    if (endereco == null) return;
    try {
      final lida = objeto(await _cliente.ler(endereco));
      await _preferencias.guardarConfiguracaoRemota({
        for (final chave in const ['praias', 'mosaicos'])
          if (texto(lida[chave]) case final valor when valor.isNotEmpty)
            chave: valor,
      });
    } on FalhaDoServico {
      return;
    }
  }

  static Uri? _https(Object? valor) {
    final endereco = Uri.tryParse(texto(valor));
    return endereco != null &&
            endereco.isScheme('https') &&
            endereco.hasAuthority
        ? endereco
        : null;
  }

  static bool _modeloValido(String modelo) =>
      modelo.startsWith('https://') &&
      const ['{z}', '{x}', '{y}'].every(modelo.contains);
}
