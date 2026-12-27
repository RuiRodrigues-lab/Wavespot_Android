import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../dominio/geo.dart';
import '../dominio/pesquisa.dart';
import '../dominio/sessao_pesquisa.dart';
import '../l10n/lingua.dart';
import 'leitura_json.dart';

abstract final class _Chave {
  static const lingua = 'lingua';
  static const maxKm = 'maxKm';
  static const tipo = 'tipoDePraia';
  static const aguaExcelente = 'aguaExcelente';
  static const aguaBoa = 'aguaBoa';
  static const tranquilas = 'tranquilas';
  static const ordem = 'ordenarPor';
  static const latitude = 'ultimaLatitude';
  static const longitude = 'ultimaLongitude';
  static const sessao = 'sessaoPesquisa';
  static const configuracao = 'configuracaoRemota';

  static const todas = {
    lingua,
    maxKm,
    tipo,
    aguaExcelente,
    aguaBoa,
    tranquilas,
    ordem,
    latitude,
    longitude,
    sessao,
    configuracao,
  };
}

/// As preferências da pessoa, já com tipos e valores por omissão.
///
/// Ler é imediato, porque ficam todas em memória ao abrir. Um valor estragado
/// vale como se não existisse.
class Preferencias {
  const Preferencias(this._guardadas);

  final SharedPreferencesWithCache _guardadas;

  static Future<Preferencias> abrir() async => Preferencias(
    await SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(
        allowList: _Chave.todas,
      ),
    ),
  );

  Lingua get lingua => Lingua.deCodigo(_ler<String>(_Chave.lingua));

  Future<void> guardarLingua(Lingua lingua) =>
      _guardadas.setString(_Chave.lingua, lingua.codigo);

  CriteriosPesquisa get criterios => CriteriosPesquisa(
    raioKm: (_ler<int>(_Chave.maxKm) ?? raioPorOmissaoKm).clamp(
      raioMinimoKm,
      raioMaximoKm,
    ),
    tipo:
        FiltroTipo.values.asNameMap()[_ler<String>(_Chave.tipo)] ??
        FiltroTipo.todas,
    aguaExcelente: _ler<bool>(_Chave.aguaExcelente) ?? false,
    aguaBoa: _ler<bool>(_Chave.aguaBoa) ?? false,
    soTranquilas: _ler<bool>(_Chave.tranquilas) ?? false,
  );

  Future<void> guardarCriterios(CriteriosPesquisa criterios) async {
    await _guardadas.setInt(_Chave.maxKm, criterios.raioKm);
    await _guardadas.setString(_Chave.tipo, criterios.tipo.name);
    await _guardadas.setBool(_Chave.aguaExcelente, criterios.aguaExcelente);
    await _guardadas.setBool(_Chave.aguaBoa, criterios.aguaBoa);
    await _guardadas.setBool(_Chave.tranquilas, criterios.soTranquilas);
  }

  Ordem get ordem =>
      Ordem.values.asNameMap()[_ler<String>(_Chave.ordem)] ?? Ordem.distancia;

  Future<void> guardarOrdem(Ordem ordem) =>
      _guardadas.setString(_Chave.ordem, ordem.name);

  /// Última posição do GPS. Nunca sai do telefone.
  Coordenadas? get ultimaPosicao {
    final ponto = Coordenadas(
      _ler<double>(_Chave.latitude) ?? 0,
      _ler<double>(_Chave.longitude) ?? 0,
    );
    return ponto.saoValidas ? ponto : null;
  }

  Future<void> guardarPosicao(Coordenadas posicao) async {
    await _guardadas.setDouble(_Chave.latitude, posicao.latitude);
    await _guardadas.setDouble(_Chave.longitude, posicao.longitude);
  }

  Future<void> esquecerPosicao() async {
    await _guardadas.remove(_Chave.latitude);
    await _guardadas.remove(_Chave.longitude);
  }

  SessaoPesquisa? get sessao {
    final dados = _lerObjeto(_Chave.sessao);
    final guardadaEm = _data(dados['guardadaEm']);
    final centro = _ponto(dados['centro']);
    if (guardadaEm == null || centro == null) return null;
    final localidade = texto(dados['localidade']);
    final vista = _ponto(dados['centroDoMapa']);
    final zoom = decimal(dados['zoom']);
    return SessaoPesquisa(
      guardadaEm: guardadaEm,
      centro: CentroPesquisa(
        centro,
        localidade: localidade.isEmpty ? null : localidade,
        regiao: texto(dados['regiao']),
      ),
      verMapa: dados['verMapa'] == true,
      vista: vista == null || zoom == null ? null : VistaDoMapa(vista, zoom),
      diaDasSugestoes: _data(dados['dia']),
    );
  }

  Future<void> guardarSessao(SessaoPesquisa sessao) => _guardadas.setString(
    _Chave.sessao,
    jsonEncode({
      'guardadaEm': sessao.guardadaEm.toUtc().toIso8601String(),
      'centro': _doPonto(sessao.centro.ponto),
      'localidade': sessao.centro.localidade,
      'regiao': sessao.centro.regiao,
      'verMapa': sessao.verMapa,
      if (sessao.vista case final vista?) ...{
        'centroDoMapa': _doPonto(vista.centro),
        'zoom': vista.zoom,
      },
      'dia': sessao.diaDasSugestoes?.toIso8601String(),
    }),
  );

  Future<void> esquecerSessao() => _guardadas.remove(_Chave.sessao);

  /// A última configuração remota válida, para valer também sem internet.
  Json get configuracaoRemota => _lerObjeto(_Chave.configuracao);

  Future<void> guardarConfiguracaoRemota(Json configuracao) =>
      _guardadas.setString(_Chave.configuracao, jsonEncode(configuracao));

  T? _ler<T>(String chave) {
    final valor = _guardadas.get(chave);
    return valor is T ? valor : null;
  }

  Json _lerObjeto(String chave) {
    try {
      return objeto(jsonDecode(_ler<String>(chave) ?? 'null'));
    } on FormatException {
      return const {};
    }
  }

  static DateTime? _data(Object? valor) => DateTime.tryParse(texto(valor));

  static List<double> _doPonto(Coordenadas ponto) => [
    ponto.latitude,
    ponto.longitude,
  ];

  static Coordenadas? _ponto(Object? valor) =>
      switch (lista(valor).map(decimal).toList()) {
        [final latitude?, final longitude?] => Coordenadas(latitude, longitude),
        _ => null,
      };
}
