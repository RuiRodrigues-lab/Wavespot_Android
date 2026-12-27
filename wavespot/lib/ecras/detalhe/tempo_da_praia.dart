import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../componentes/acoes.dart';
import '../../componentes/caixas.dart';
import '../../componentes/linhas.dart';
import '../../dominio/condicoes_praia.dart';
import '../../dominio/dias.dart';
import '../../dominio/praia.dart';
import '../../dominio/previsao.dart';
import '../../estado/detalhe.dart';
import '../../estado/hoje.dart';
import '../../l10n/gerado/app_localizations.dart';
import '../../servicos/outras_apps.dart';
import '../../tema/letra.dart';
import '../../textos/avisos.dart';
import '../../textos/comuns.dart';
import '../../textos/tempo.dart';
import 'melhor_hora.dart';
import 'ondas.dart';

/// O tempo e o mar de hoje, a melhor hora, as ondas e os próximos dias.
class TempoDaPraia extends ConsumerWidget {
  const TempoDaPraia(this.praia, {super.key});

  final Praia praia;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textos = AppLocalizations.of(context);
    final tempo = ref.watch(condicoesProvider(sitioDe(praia)));
    final hoje = ref.watch(hojeProvider);
    final lidas = tempo.value;
    // Uma falha não tira do ecrã o tempo de hoje, mas o de outro dia sai logo.
    final condicoes = lidas != null && diaDe(lidas.lidasEm) == hoje
        ? lidas
        : null;
    if (condicoes == null) {
      return CartaoDeLinhas(
        titulo: praia.mar ? textos.tempoEMarHoje : textos.tempoHoje,
        linhas: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Semantics(
              liveRegion: true,
              child: tempo.isLoading
                  ? Text(textos.aLerOTempo, style: Letra.corpo)
                  : FalhaComRepetir(
                      texto: textos.naoFoiPossivelLerOTempoPrecisaDe,
                      repetir: textos.tentarDeNovo,
                      aoRepetir: () =>
                          ref.invalidate(condicoesProvider(sitioDe(praia))),
                    ),
            ),
          ),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Hoje(praia, condicoes),
        CartaoDaMelhorHora(condicoes),
        CartaoDasOndas(condicoes),
        if (condicoes.tempo.dias.isNotEmpty) ...[
          const SizedBox(height: 16),
          _ProximosDias(condicoes.tempo.dias),
        ],
      ],
    );
  }
}

class _Hoje extends ConsumerWidget {
  const _Hoje(this.praia, this.condicoes);

  final Praia praia;
  final CondicoesPraia condicoes;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textos = AppLocalizations.of(context);
    final avisos = ref.watch(avisosProvider(sitioDe(praia))).value;
    final distrito = avisos?.distrito;
    final tempo = condicoes.tempo;
    final hoje = condicoes.hoje;
    final mar = condicoes.mar;
    final linhas = <(String, String?)>[
      (textos.agoraTitulo, textos.tempoResumido(tempo.temperatura, tempo.ceu)),
      (textos.minimaEMaxima, hoje == null ? null : textos.minimaMaxima(hoje)),
      (textos.vento, _se(tempo.vento, textos.velocidade)),
      (textos.indiceUvMaximo, _se(hoje?.uv, textos.indiceUv)),
      (textos.nascerDoSol, _se(hoje?.nascerDoSol, textos.horaEMinutos)),
      (textos.porDoSol, _se(hoje?.porDoSol, textos.horaEMinutos)),
      if (avisos != null && distrito != null)
        (
          textos.avisosDoIpmaZona(textos.zona(distrito)),
          textos.contarAvisos(avisos),
        ),
      (textos.alturaDasOndas, _se(mar?.alturaDasOndas, textos.altura)),
      (textos.aguaDoMar, _se(mar?.temperaturaDaAgua, textos.temperatura)),
      (textos.proximaMareCheia, _se(condicoes.mareCheia, textos.mare)),
      (textos.proximaMareVazia, _se(condicoes.mareVazia, textos.mare)),
    ];
    final temMares = condicoes.mareCheia != null || condicoes.mareVazia != null;
    return CartaoDeLinhas(
      titulo: praia.mar ? textos.tempoEMarHoje : textos.tempoHoje,
      linhas: [
        for (final (nome, valor) in linhas)
          if (valor != null && valor.isNotEmpty) LinhaDeDados(nome, valor),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (temMares)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  textos.maresAproximadasCalculadasPorUmModeloNaoServem,
                  style: Letra.nota,
                ),
              ),
            Ligacao(
              textos.dadosDoTempoOpenMeteoCom,
              aoTocar: () => Acoes(context, ref).abrir(siteDoOpenMeteo),
            ),
          ],
        ),
      ],
    );
  }

  static String? _se<T extends Object>(T? valor, String Function(T) emTexto) =>
      valor == null ? null : emTexto(valor);
}

class _ProximosDias extends StatelessWidget {
  const _ProximosDias(this.dias);

  final List<DiaPrevisto> dias;

  @override
  Widget build(BuildContext context) {
    final textos = AppLocalizations.of(context);
    return CartaoDeLinhas(
      linhas: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TituloDeCartao(textos.proximos7Dias),
              Text(
                textos.temperaturaVentoEIndiceUvMaximosDeCada,
                style: Letra.legenda,
              ),
            ],
          ),
        ),
        for (final (indice, dia) in dias.indexed)
          MergeSemantics(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          textos.nomeDoDiaPrevisto(indice, dia.data),
                          style: Letra.corpoForte,
                        ),
                        if (dia.ceu case final ceu?)
                          Text(
                            maiuscula(textos.ceu(ceu.name)),
                            style: Letra.legenda,
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        if (dia.maxima case final maxima?)
                          Text(
                            textos.temperatura(maxima),
                            style: Letra.corpoForte,
                          ),
                        Text(
                          textos.ventoEUv(dia),
                          textAlign: TextAlign.end,
                          style: Letra.legenda,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
