import '../dominio/avisos_ipma.dart';
import 'cliente_json.dart';
import 'leitura_json.dart';

final _avisos = Uri.parse(
  'https://api.ipma.pt/open-data/forecast/warnings/warnings_www.json',
);

/// Avisos meteorológicos do IPMA. O ficheiro é o mesmo para todo o país, por
/// isso não é preciso dizer onde fica a praia.
class IpmaApi {
  const IpmaApi(this._cliente);

  final ClienteJson _cliente;

  /// Os avisos amarelos, laranja e vermelhos de todos os distritos.
  Future<List<AvisoIpma>> avisos() async {
    final resposta = await _cliente.ler(_avisos);
    if (resposta is! List) throw const FalhaDoServico('sem lista de avisos');
    return [for (final aviso in resposta.map(objeto)) ?_ler(aviso)];
  }

  static AvisoIpma? _ler(Json aviso) {
    final nivel = NivelAviso.deCodigo(texto(aviso['awarenessLevelID']));
    final inicio = _data(aviso['startTime']);
    final fim = _data(aviso['endTime']);
    if (nivel == null || inicio == null || fim == null) return null;
    return AvisoIpma(
      area: texto(aviso['idAreaAviso']),
      nivel: nivel,
      nomeDoTipo: texto(aviso['awarenessTypeName']),
      inicio: inicio,
      fim: fim,
      texto: texto(aviso['text']),
    );
  }

  /// O IPMA dá as horas em UTC, sem o dizer.
  static DateTime? _data(Object? valor) =>
      valor is String ? DateTime.tryParse('${valor}Z') : null;
}
