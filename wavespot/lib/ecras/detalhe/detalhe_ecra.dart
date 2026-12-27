import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../componentes/acoes.dart';
import '../../componentes/barra_de_baixo.dart';
import '../../componentes/cabecalho.dart';
import '../../componentes/caixas.dart';
import '../../componentes/coracao.dart';
import '../../dominio/link_praia.dart';
import '../../dominio/praia.dart';
import '../../estado/detalhe.dart';
import '../../estado/guardadas.dart';
import '../../l10n/gerado/app_localizations.dart';
import '../../rotas.dart';
import 'praia_no_detalhe.dart';

/// Uma praia, aberta de dentro da app ou por um link partilhado.
class DetalheEcra extends ConsumerWidget {
  const DetalheEcra({required this.link, this.daPesquisa = false, super.key});

  /// `null` quando o link não se percebe.
  final LinkPraia? link;
  final bool daPesquisa;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textos = AppLocalizations.of(context);
    final link = this.link;
    final procurada = link == null
        ? const AsyncData<PraiaProcurada>((praia: null, semRede: false))
        : ref.watch(praiaDoLinkProvider(link));
    final praia = procurada.value?.praia;
    return PopScope(
      // Aberto por um link não há nada por baixo: voltar vai para a pesquisa.
      canPop: context.canPop(),
      onPopInvokedWithResult: (saiu, _) {
        if (!saiu) context.go(Rotas.pesquisar);
      },
      child: Scaffold(
        appBar: Cabecalho(
          textos.detalheDaPraia,
          aEsquerda: IconButton(
            onPressed: context.voltarOuPesquisar,
            icon: Icon(
              Icons.arrow_back_ios_new,
              semanticLabel: context.canPop()
                  ? textos.voltar
                  : textos.irParaAPesquisa,
            ),
          ),
          aDireita: praia == null
              ? null
              : Coracao(
                  cheio: ref.watch(ehFavoritaProvider(praia)),
                  aoTocar: () => Acoes(context, ref).mudarFavorita(praia),
                ),
        ),
        bottomNavigationBar: BarraDeBaixo(
          aoEscolher: (indice) => context.go(Rotas.separadores[indice]),
        ),
        body: _corpo(context, ref, procurada, praia),
      ),
    );
  }

  Widget _corpo(
    BuildContext context,
    WidgetRef ref,
    AsyncValue<PraiaProcurada> procurada,
    Praia? praia,
  ) {
    final textos = AppLocalizations.of(context);
    final link = this.link;
    if (praia != null) return PraiaNoDetalhe(praia, daPesquisa: daPesquisa);
    if (link == null) return _Falha(textos.linkInvalido);
    if (procurada.isLoading) return _AProcurar(textos.aProcurarAPraia);
    final semRede = procurada.value?.semRede ?? true;
    return _Falha(
      semRede
          ? textos.estaPraiaAindaNaoEstaNesteTelefoneE
          : textos.estaPraiaJaNaoEstaNaListaAtualize,
      acao: semRede
          ? OutlinedButton(
              onPressed: () => ref.invalidate(praiaDoLinkProvider(link)),
              child: Text(textos.tentarDeNovo),
            )
          : FilledButton(
              onPressed: () => context.go(Rotas.informacao),
              child: Text(textos.atualizarPraias),
            ),
    );
  }
}

class _Falha extends StatelessWidget {
  const _Falha(this.texto, {this.acao});

  final String texto;
  final Widget? acao;

  @override
  Widget build(BuildContext context) =>
      SingleChildScrollView(child: EstadoVazio(texto, acao: acao));
}

class _AProcurar extends StatelessWidget {
  const _AProcurar(this.texto);

  final String texto;

  @override
  Widget build(BuildContext context) => Center(
    child: Semantics(
      liveRegion: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 16),
          Text(texto),
        ],
      ),
    ),
  );
}
