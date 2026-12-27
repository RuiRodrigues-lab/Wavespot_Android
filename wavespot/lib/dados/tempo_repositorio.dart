import '../dominio/condicoes_praia.dart';
import '../dominio/dias.dart';
import '../dominio/geo.dart';
import '../dominio/localidades.dart';
import '../dominio/previsao.dart';
import 'cliente_json.dart';
import 'open_meteo_api.dart';

/// Tempo e mar das praias, com o tempo de várias guardado em memória.
class TempoRepositorio {
  TempoRepositorio(this._api, {this._relogio = DateTime.now});

  static const validade = Duration(minutes: 15);

  final OpenMeteoApi _api;
  final DateTime Function() _relogio;
  final _lidas = <_Chave, ({DateTime quando, CondicoesTempo tempo})>{};

  /// Tudo o que o detalhe mostra. Lança [FalhaDoServico] se o tempo falhar.
  ///
  /// Se só o mar falhar, vem o tempo sem o mar.
  Future<CondicoesPraia> daPraia(Coordenadas praia, {required bool mar}) async {
    final (tempo, noMar) =
        await (
          _api.previsao(praia),
          mar ? _marOuNada(praia) : Future<PrevisaoMar?>.value(),
        ).wait.onError<ParallelWaitError<Object?, Object?>>(
          (_, _) => throw const FalhaDoServico('sem tempo'),
        );
    return CondicoesPraia.calcular(tempo, noMar, _relogio());
  }

  /// O tempo em cada praia, pela mesma ordem: agora ou, com [dia], a previsão
  /// para o dia todo. Só pede as que ainda não tem.
  Future<List<CondicoesTempo>> dasPraias(
    List<Coordenadas> praias, {
    DateTime? dia,
  }) async {
    final quando = _relogio();
    _lidas.removeWhere((_, lida) => quando.difference(lida.quando) >= validade);
    // Agora também depende do dia: à meia-noite deixa de servir.
    final chaves = [
      for (final praia in praias)
        (praia: praia, dia: diaDe(dia ?? quando), agora: dia == null),
    ];
    final emFalta = chaves.where((c) => !_lidas.containsKey(c)).toSet();
    if (emFalta.isNotEmpty) {
      final sitios = [for (final chave in emFalta) chave.praia];
      final tempos = dia == null
          ? await _api.agora(sitios)
          : await _api.noDia(sitios, dia);
      for (final (i, chave) in emFalta.indexed) {
        _lidas[chave] = (quando: quando, tempo: tempos[i]);
      }
    }
    return [for (final chave in chaves) _lidas[chave]!.tempo];
  }

  /// Localidades em Portugal com este nome, até 6.
  Future<List<Localidade>> localidades(String nome) async =>
      escolherLocalidades(await _api.lugares(nome), nome);

  Future<PrevisaoMar?> _marOuNada(Coordenadas praia) async {
    try {
      return await _api.mar(praia);
    } on FalhaDoServico {
      return null;
    }
  }
}

typedef _Chave = ({Coordenadas praia, DateTime dia, bool agora});
