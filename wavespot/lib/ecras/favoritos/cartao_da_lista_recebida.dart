import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../componentes/cartao.dart';
import '../../componentes/linhas.dart';
import '../../dominio/link_favoritas.dart';
import '../../dominio/praia.dart';
import '../../estado/dependencias.dart';
import '../../estado/lista_recebida.dart';
import '../../estado/mensagens.dart';
import '../../l10n/gerado/app_localizations.dart';
import '../../tema/cores.dart';
import '../../tema/letra.dart';

/// As favoritas que alguém partilhou. Só entram se a pessoa quiser.
///
/// Mostra apenas nomes da lista deste telefone, nunca texto vindo do link.
class CartaoDaListaRecebida extends ConsumerWidget {
  const CartaoDaListaRecebida(this.lista, {required this.aoFechar, super.key});

  final String lista;
  final VoidCallback aoFechar;

  Future<void> _adicionar(
    BuildContext context,
    WidgetRef ref,
    List<Praia> praias,
  ) async {
    final textos = AppLocalizations.of(context);
    final mensagens = ref.read(mensagemProvider.notifier);
    try {
      final quantas = await ref
          .read(favoritasRepositorioProvider)
          .adicionar(praias);
      mensagens.mostrar(
        textos.praiasAdicionadas(quantas),
        TipoDeMensagem.sucesso,
      );
      if (context.mounted) aoFechar();
    } on Exception {
      mensagens.mostrar(
        textos.naoFoiPossivelGuardarAAlteracaoTenteDe,
        TipoDeMensagem.erro,
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textos = AppLocalizations.of(context);
    final recebida = ref.watch(listaRecebidaProvider(lista));
    final fechar = OutlinedButton(
      onPressed: aoFechar,
      child: Text(textos.fechar),
    );
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: textos.listaDePraiasRecebida,
      child: Cartao(
        borda: const BorderSide(color: Cores.primaria, width: 2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: switch (recebida) {
            null => [Text(textos.aLerAListaDePraiasQueRecebeu)],
            ListaInvalida() => [
              TituloDeCartao(textos.naoFoiPossivelLerAListaQueRecebeu),
              const SizedBox(height: 4),
              Text(textos.oLinkEstaIncompletoPecaAQuemO, style: Letra.corpo),
              const SizedBox(height: 12),
              fechar,
            ],
            ListaReconhecida(:final praias, :final desconhecidas) => [
              TituloDeCartao(textos.recebeuLista(praias.length)),
              const SizedBox(height: 12),
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 260),
                child: ListView(
                  shrinkWrap: true,
                  primary: false,
                  padding: EdgeInsets.zero,
                  children: [for (final recebida in praias) _Praia(recebida)],
                ),
              ),
              if (desconhecidas > 0)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    textos.praiasDoLinkQueJaNaoExistem(desconhecidas),
                    style: Letra.legenda,
                  ),
                ),
              const SizedBox(height: 12),
              if (recebida.novas.isEmpty) ...[
                Text(textos.jaEstaoTodasNosSeusFavoritos, style: Letra.corpo),
                const SizedBox(height: 12),
                fechar,
              ] else ...[
                FilledButton(
                  onPressed: () =>
                      _adicionar(context, ref, recebida.novas.toList()),
                  child: Text(
                    textos.adicionarPraiasAosFavoritos(recebida.novas.length),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: aoFechar,
                  child: Text(textos.agoraNao),
                ),
              ],
            ],
          },
        ),
      ),
    );
  }
}

class _Praia extends StatelessWidget {
  const _Praia(this.recebida);

  final PraiaRecebida recebida;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Cores.borda)),
      ),
      child: Row(
        children: [
          Expanded(child: Text(recebida.praia.nome, style: Letra.corpo)),
          if (recebida.jaFavorita)
            Text(AppLocalizations.of(context).jaEFavorita, style: Letra.nota),
        ],
      ),
    ),
  );
}
