import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../componentes/caixas.dart';
import '../../dominio/catalogo.dart';
import '../../dominio/geo.dart';
import '../../dominio/praia.dart';
import '../../dominio/procura_nome.dart';
import '../../estado/posicao.dart';
import '../../l10n/gerado/app_localizations.dart';
import '../../rotas.dart';
import '../../tema/cores.dart';
import '../../tema/letra.dart';
import '../../tema/tema.dart';
import '../../textos/comuns.dart';
import '../../textos/praias.dart';

/// As praias com o nome escrito. Não usa o GPS nem a internet.
class ProcuraPorNome extends ConsumerWidget {
  const ProcuraPorNome({
    required this.catalogo,
    required this.nome,
    required this.campo,
    super.key,
  });

  final CatalogoPraias catalogo;
  final String nome;

  /// O campo de texto, que desliza com a lista.
  final Widget campo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textos = AppLocalizations.of(context);
    final posicao = ref.watch(posicaoProvider);
    final praias = procurarPorNome(catalogo.praias, nome);
    return CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        SliverToBoxAdapter(child: campo),
        if (praias.isEmpty)
          SliverToBoxAdapter(child: EstadoVazio(textos.nenhumaPraiaComEsseNome))
        else ...[
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(margem, 0, margem, 8),
            sliver: SliverToBoxAdapter(
              child: Semantics(
                liveRegion: true,
                child: Text(
                  [
                    textos.totalPraias(praias.length),
                    if (posicao != null)
                      textos.distanciasDesdeUltimaLocalizacao,
                  ].join(' · '),
                  style: Letra.legenda,
                ),
              ),
            ),
          ),
          SliverList.builder(
            itemCount: praias.length,
            itemBuilder: (context, indice) =>
                _Encontrada(praias[indice], posicao: posicao),
          ),
        ],
      ],
    );
  }
}

class _Encontrada extends StatelessWidget {
  const _Encontrada(this.praia, {required this.posicao});

  final Praia praia;
  final Coordenadas? posicao;

  @override
  Widget build(BuildContext context) {
    final textos = AppLocalizations.of(context);
    return Material(
      color: Cores.cartao,
      child: InkWell(
        onTap: () => context.abrirPraia(praia),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: margem, vertical: 12),
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: Cores.borda)),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(praia.nome, style: Letra.titulo),
                    Text(
                      [
                        textos.beachScoreSozinho(praia),
                        if (posicao case final posicao?)
                          textos.aKm(
                            textos.km(distanciaKm(posicao, praia.coordenadas)),
                          ),
                      ].join(' · '),
                      style: Letra.destaque,
                    ),
                    Text(
                      '${textos.tipo(praia.tipo)} · '
                      '${textos.aguaClasse(textos.classeDaAgua(praia))}',
                      style: Letra.corpo,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
