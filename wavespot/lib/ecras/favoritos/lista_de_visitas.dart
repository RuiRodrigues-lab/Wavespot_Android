import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../componentes/caixas.dart';
import '../../componentes/cartao.dart';
import '../../componentes/confirmar.dart';
import '../../dominio/catalogo.dart';
import '../../dominio/guardadas.dart';
import '../../estado/dependencias.dart';
import '../../estado/guardadas.dart';
import '../../estado/mensagens.dart';
import '../../l10n/gerado/app_localizations.dart';
import '../../rotas.dart';
import '../../tema/cores.dart';
import '../../tema/letra.dart';
import '../../tema/tema.dart';
import '../../textos/comuns.dart';
import '../../textos/praias.dart';

/// As praias visitadas, da mais recente para a mais antiga.
class ListaDeVisitas extends ConsumerWidget {
  const ListaDeVisitas(this.catalogo, {super.key});

  final CatalogoPraias catalogo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final visitas = ref.watch(visitasProvider).value;
    if (visitas == null) return const SliverToBoxAdapter();
    if (visitas.isEmpty) {
      return SliverToBoxAdapter(
        child: EstadoVazio(
          AppLocalizations.of(context)
              .aindaNaoMarcouNenhumaPraiaComoVisitadaAbra,
        ),
      );
    }
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: margem),
      sliver: SliverList.separated(
        itemCount: visitas.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, indice) =>
            _Cartao(visitas[indice], catalogo: catalogo),
      ),
    );
  }
}

class _Cartao extends ConsumerWidget {
  const _Cartao(this.visita, {required this.catalogo});

  final Visita visita;
  final CatalogoPraias catalogo;

  void _abrir(BuildContext context, WidgetRef ref) {
    final praia = visita.praiaEm(catalogo);
    if (praia != null) {
      context.abrirPraia(praia);
      return;
    }
    ref
        .read(mensagemProvider.notifier)
        .mostrar(
          AppLocalizations.of(context).estaPraiaJaNaoEstaNaListaAtualize2,
          TipoDeMensagem.aviso,
        );
  }

  Future<void> _remover(BuildContext context, WidgetRef ref) async {
    final textos = AppLocalizations.of(context);
    final mensagens = ref.read(mensagemProvider.notifier);
    final visitas = ref.read(visitasRepositorioProvider);
    final sim = await confirmar(
      context,
      pergunta: textos.removerEstaVisitaEANota,
      acao: textos.remover,
    );
    if (!sim) return;
    try {
      await visitas.remover(visita);
      mensagens.mostrar(textos.visitaRemovida, TipoDeMensagem.sucesso);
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
    return Cartao(
      aoTocar: () => _abrir(context, ref),
      margemInterior: const EdgeInsets.fromLTRB(margem, 12, 4, 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(visita.nome, style: Letra.titulo),
                Text(
                  '${textos.tipo(visita.tipo)} · '
                  '${textos.visitadaEmMinuscula(dataCompleta(visita.data))}',
                  style: Letra.legenda,
                ),
                if (visita.nota.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(visita.nota, style: Letra.corpo),
                  ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => _remover(context, ref),
            color: Cores.erro,
            icon: Icon(
              Icons.delete_outline,
              semanticLabel: textos.removerVisitaPraia(visita.nome),
            ),
          ),
        ],
      ),
    );
  }
}
