import '../dominio/pesquisa.dart';
import '../dominio/praia.dart';
import '../l10n/gerado/app_localizations.dart';
import 'comuns.dart';

/// Frases sobre as praias, na língua da app.
extension PraiasEmTexto on AppLocalizations {
  /// A classe da água traduzida. Uma que a app não conheça fica em português.
  String classeDaAgua(Praia praia) => switch (praia.classe) {
    ClasseAgua.excelente => classeExcelente,
    ClasseAgua.boa => classeBoa,
    ClasseAgua.aceitavel => classeAceitavel,
    ClasseAgua.ma => classeMa,
    ClasseAgua.destaEpoca => classeDestaEpoca,
    ClasseAgua.naoIdentificada => classeNaoIdentificada,
    ClasseAgua.semDados => classeSemDados,
    null => praia.classeDeQualidade,
  };

  String tipo(TipoPraia tipo) => switch (tipo) {
    TipoPraia.mar => praiaDeMar,
    TipoPraia.fluvial => praiaFluvial,
  };

  String descricaoDaImagem(TipoPraia tipo) => switch (tipo) {
    TipoPraia.mar => imagemIlustrativaDeUmaPraiaDeMar,
    TipoPraia.fluvial => imagemIlustrativaDeUmaPraiaFluvial,
  };

  /// O que foi pedido, como "Até 40 km · mar · água excelente".
  String resumoDosCriterios(
    CriteriosPesquisa criterios, {
    bool ultimaLocalizacao = false,
  }) => [
    ateKm('${criterios.raioKm}'),
    ...switch (criterios.tipo) {
      FiltroTipo.todas => const <String>[],
      FiltroTipo.mar => [filtroMar],
      FiltroTipo.fluvial => [filtroFluviais],
    },
    if (criterios.aguaBoa)
      filtroAguaBoaOuExcelente
    else if (criterios.aguaExcelente)
      filtroAguaExcelente,
    if (criterios.soTranquilas) filtroTranquilas,
    if (ultimaLocalizacao) distanciasDesdeUltimaLocalizacao,
  ].join(' · ');

  /// Explica porque não há resultados. [local] é a localidade, se houver.
  String semResultados(CriteriosPesquisa criterios, {String? local}) {
    final raio = '${criterios.raioKm}';
    if (local == null) {
      return criterios.temFiltros
          ? semPraiasAssimNoRaio(raio)
          : semPraiasNoRaio(raio);
    }
    return criterios.temFiltros
        ? semPraiasAssimNoRaioDe(raio, local)
        : semPraiasNoRaioDe(raio, local);
  }

  /// "Peniche, Distrito de Leiria". O serviço responde sempre em português.
  String regiaoTraduzida(String regiao) => regiao
      .replaceAll(RegExp('Distrito d[eoa]'), regiaoDistritoDe)
      .replaceAll('Açores', acores);

  /// "BeachScore: 8,78" ou "BeachScore: por confirmar".
  String beachScoreDe(Praia praia) =>
      'BeachScore: ${praia.porConfirmar ? porConfirmar : beachScore(praia.beachScore)}';

  /// O mesmo onde a avaliação não aparece ao lado: "BeachScore: 8,78" ou
  /// "Avaliação por confirmar".
  String beachScoreSozinho(Praia praia) =>
      praia.porConfirmar ? avaliacaoPorConfirmar : beachScoreDe(praia);

  /// O mesmo a meio de uma frase: "BeachScore 8,78" ou "Avaliação por
  /// confirmar".
  String beachScoreSeguido(Praia praia) => praia.porConfirmar
      ? avaliacaoPorConfirmar
      : 'BeachScore ${beachScore(praia.beachScore)}';

  /// "Avaliação: 4,7 · 15404 votos", ou que está por confirmar.
  String avaliacaoEVotos(double rating, int votos, {required bool certa}) =>
      certa
      ? '${avaliacaoValor(avaliacaoDoGoogle(rating))} · ${totalVotos(votos)}'
      : avaliacaoPorConfirmar;

  /// Sempre com ponto decimal, em todas as línguas.
  String coordenadasDe(Praia praia) =>
      '${praia.coordenadas.latitude.toStringAsFixed(5)}, '
      '${praia.coordenadas.longitude.toStringAsFixed(5)}';

  String distanciaA(double distancia, {String? local}) => local == null
      ? distanciaKm(km(distancia))
      : distanciaAKm(local, km(distancia));
}
