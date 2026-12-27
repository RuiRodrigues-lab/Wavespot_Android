import '../dominio/avisos_ipma.dart';
import '../dominio/geo.dart';
import 'cliente_json.dart';
import 'ipma_api.dart';

/// Avisos por praia, com o ficheiro do IPMA guardado em memória.
class AvisosRepositorio {
  AvisosRepositorio(this._api, {this._relogio = DateTime.now});

  static const validade = Duration(minutes: 20);

  final IpmaApi _api;
  final DateTime Function() _relogio;

  ({DateTime quando, List<AvisoIpma> avisos})? _lidos;

  /// Nunca falha: sem resposta valem os avisos já lidos que ainda estejam em
  /// vigor, e o resultado diz que não houve resposta.
  Future<AvisosDaPraia> daPraia(Coordenadas praia, {required bool mar}) async {
    final distrito = distritoDe(praia);
    if (distrito == null) return const AvisosDaPraia(distrito: null);
    final (avisos, semResposta) = await _ler();
    return AvisosDaPraia(
      distrito: distrito,
      semResposta: semResposta,
      avisos: avisosEmVigor(
        avisos,
        distrito: distrito,
        mar: mar,
        agora: _relogio(),
      ),
    );
  }

  Future<(List<AvisoIpma>, bool semResposta)> _ler() async {
    final lidos = _lidos;
    if (lidos != null && _relogio().difference(lidos.quando) < validade) {
      return (lidos.avisos, false);
    }
    try {
      final avisos = await _api.avisos();
      _lidos = (quando: _relogio(), avisos: avisos);
      return (avisos, false);
    } on FalhaDoServico {
      return (lidos?.avisos ?? const <AvisoIpma>[], true);
    }
  }
}
