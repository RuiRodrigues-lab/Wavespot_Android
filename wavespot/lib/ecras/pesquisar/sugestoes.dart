import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../componentes/acoes.dart';
import '../../componentes/caixas.dart';
import '../../componentes/cartao.dart';
import '../../componentes/linhas.dart';
import '../../componentes/segmentado.dart';
import '../../dominio/dias.dart';
import '../../dominio/sugestoes.dart';
import '../../estado/hoje.dart';
import '../../estado/pesquisa.dart';
import '../../l10n/gerado/app_localizations.dart';
import '../../rotas.dart';
import '../../servicos/outras_apps.dart';
import '../../tema/cores.dart';
import '../../tema/letra.dart';
import '../../tema/tema.dart';
import '../../textos/comuns.dart';
import '../../textos/tempo.dart';

/// "Melhores para hoje", ou para um dos seis dias seguintes.
class CartaoDeSugestoes extends ConsumerWidget {
  const CartaoDeSugestoes({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sugestoes = ref.watch(sugestoesProvider);
    final haPoucas = ref.watch(
      resultadosProvider.select((r) => r.length <= resultadosParaSugerir),
    );
    if (haPoucas || (sugestoes.value?.isEmpty ?? false)) {
      return const SizedBox.shrink();
    }
    final textos = AppLocalizations.of(context);
    final hoje = ref.watch(hojeProvider);
    final escolhido = ref.watch(diaDasSugestoesProvider);
    final titulo = switch (escolhido) {
      0 => textos.hoje,
      1 => textos.amanha,
      _ => textos.diaDaSemana(indiceDaSemana(somarDias(hoje, escolhido))),
    };
    return Padding(
      padding: const EdgeInsets.fromLTRB(margem, 0, margem, margem),
      child: Cartao(
        margemInterior: const EdgeInsets.fromLTRB(margem, margem, margem, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TituloDeCartao(textos.melhoresPara(titulo)),
            Text(
              escolhido == 0
                  ? textos.criterioSugestoesHoje
                  : textos.criterioSugestoesOutroDia,
              style: Letra.legenda,
            ),
            const SizedBox(height: 8),
            Segmentado(
              descricao: textos.data,
              desliza: true,
              opcoes: [
                for (var dia = 0; dia < diasDeSugestoes; dia++)
                  (dia, _nomeCurto(textos, hoje, dia)),
              ],
              escolhida: escolhido,
              aoEscolher: (dia) => ref
                  .read(pesquisaProvider.notifier)
                  .escolherDia(dia == 0 ? null : somarDias(hoje, dia)),
            ),
            const SizedBox(height: 12),
            const Divider(),
            sugestoes.when(
              data: (praias) => _Praias(praias, hoje: escolhido == 0),
              error: (_, _) => _AreaDeEspera(
                child: FalhaComRepetir(
                  texto: textos.naoFoiPossivelVerOTempoPrecisaDe,
                  repetir: textos.tentarDeNovo,
                  aoRepetir: () => ref.invalidate(sugestoesProvider),
                ),
              ),
              loading: () => _AreaDeEspera(
                child: Text(textos.aVerOTempoEmCadaPraia, style: Letra.legenda),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String _nomeCurto(AppLocalizations textos, DateTime hoje, int dia) {
    if (dia == 0) return textos.hojeTitulo;
    if (dia == 1) return textos.amanhaTitulo;
    final data = somarDias(hoje, dia);
    return '${textos.diaDaSemanaCurto(indiceDaSemana(data))} ${data.day}';
  }
}

/// Ocupa quase o mesmo que as três praias, para a lista não saltar.
class _AreaDeEspera extends StatelessWidget {
  const _AreaDeEspera({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: const BoxConstraints(minHeight: 260),
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: margem),
      child: Align(
        alignment: Alignment.topLeft,
        child: Semantics(liveRegion: true, child: child),
      ),
    ),
  );
}

class _Praias extends ConsumerWidget {
  const _Praias(this.sugestoes, {required this.hoje});

  final List<Sugestao> sugestoes;
  final bool hoje;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textos = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final sugestao in sugestoes) ...[
          _Praia(sugestao, hoje: hoje),
          const Divider(),
        ],
        Ligacao(
          textos.dadosDoTempoOpenMeteoCom,
          aoTocar: () => Acoes(context, ref).abrir(siteDoOpenMeteo),
        ),
      ],
    );
  }
}

class _Praia extends StatelessWidget {
  const _Praia(this.sugestao, {required this.hoje});

  final Sugestao sugestao;
  final bool hoje;

  @override
  Widget build(BuildContext context) {
    final textos = AppLocalizations.of(context);
    final praia = sugestao.encontrada.praia;
    return Semantics(
      button: true,
      child: InkWell(
        onTap: () => context.abrirPraia(praia, daPesquisa: true),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(praia.nome, style: Letra.corpoForte),
                    Text(
                      '${textos.aKm(textos.km(sugestao.encontrada.distanciaKm))}'
                      ' · BeachScore ${textos.beachScore(praia.beachScore)}',
                      style: Letra.legenda,
                    ),
                    Text(
                      hoje
                          ? textos.tempoComVento(sugestao.tempo)
                          : textos.maximaComVento(sugestao.tempo),
                      style: Letra.legenda,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Cores.texto),
            ],
          ),
        ),
      ),
    );
  }
}
