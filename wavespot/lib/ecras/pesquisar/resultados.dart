import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../componentes/acoes.dart';
import '../../componentes/caixas.dart';
import '../../componentes/cartao_de_praia.dart';
import '../../componentes/deslizavel.dart';
import '../../componentes/segmentado.dart';
import '../../dominio/pesquisa.dart';
import '../../estado/guardadas.dart';
import '../../estado/pesquisa.dart';
import '../../l10n/gerado/app_localizations.dart';
import '../../rotas.dart';
import '../../tema/letra.dart';
import '../../tema/tema.dart';
import '../../textos/praias.dart';
import 'cartao_do_total.dart';
import 'mapa_dos_resultados.dart';
import 'sugestoes.dart';

/// As praias encontradas, em lista ou no mapa.
class Resultados extends ConsumerWidget {
  const Resultados({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textos = AppLocalizations.of(context);
    final pesquisa = ref.read(pesquisaProvider.notifier);
    final verMapa = ref.watch(pesquisaProvider.select((e) => e.verMapa));
    final centro = ref.watch(pesquisaProvider.select((e) => e.centro));
    final vazio = ref.watch(resultadosProvider.select((r) => r.isEmpty));
    final localidade = centro?.localidade;
    final regiao = textos.regiaoTraduzida(centro?.regiao ?? '');

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.all(margem),
          sliver: SliverList.list(
            children: [
              Center(
                child: OutlinedButton(
                  onPressed: pesquisa.nova,
                  child: Text(textos.novaPesquisa),
                ),
              ),
              if (localidade != null) ...[
                const SizedBox(height: 16),
                Semantics(
                  header: true,
                  child: Text(
                    textos.praiasPertoDe(localidade),
                    textAlign: TextAlign.center,
                    style: Letra.titulo,
                  ),
                ),
                if (regiao.isNotEmpty)
                  Text(
                    regiao,
                    textAlign: TextAlign.center,
                    style: Letra.legenda,
                  ),
              ],
              const SizedBox(height: 16),
              Segmentado(
                descricao: '${textos.lista}, ${textos.mapa}',
                opcoes: [(false, textos.lista), (true, textos.mapa)],
                escolhida: verMapa,
                aoEscolher: (mapa) => pesquisa.mudarVista(mapa: mapa),
              ),
              const SizedBox(height: 16),
              const CartaoDoTotal(),
            ],
          ),
        ),
        if (vazio)
          const SliverToBoxAdapter(child: _SemResultados())
        else if (verMapa)
          const SliverToBoxAdapter(child: MapaDosResultados())
        else ...[
          const SliverToBoxAdapter(child: CartaoDeSugestoes()),
          const SliverToBoxAdapter(child: _Ordem()),
          const _Lista(),
        ],
        const SliverToBoxAdapter(child: SizedBox(height: margem)),
      ],
    );
  }
}

class _SemResultados extends ConsumerWidget {
  const _SemResultados();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textos = AppLocalizations.of(context);
    final criterios = ref.watch(pesquisaProvider.select((e) => e.criterios));
    final local = ref.watch(
      pesquisaProvider.select((e) => e.centro?.localidade),
    );
    return EstadoVazio(
      textos.semResultados(criterios, local: local),
      acao: criterios.temFiltros
          ? OutlinedButton(
              onPressed: () => ref
                  .read(pesquisaProvider.notifier)
                  .mudarCriterios(criterios.semFiltros),
              child: Text(textos.tirarOsFiltros),
            )
          : null,
    );
  }
}

class _Ordem extends ConsumerWidget {
  const _Ordem();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textos = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(margem, 0, margem, margem),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ExcludeSemantics(
            child: Text(
              textos.ordenarPor,
              textAlign: TextAlign.center,
              style: Letra.legenda,
            ),
          ),
          const SizedBox(height: 4),
          Segmentado(
            descricao: textos.ordenarPor,
            opcoes: [
              (Ordem.distancia, textos.distancia),
              (Ordem.beachScore, 'BeachScore'),
              (Ordem.avaliacao, textos.avaliacao),
            ],
            escolhida: ref.watch(pesquisaProvider.select((e) => e.ordem)),
            aoEscolher: ref.read(pesquisaProvider.notifier).mudarOrdem,
          ),
        ],
      ),
    );
  }
}

class _Lista extends ConsumerWidget {
  const _Lista();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final praias = ref.watch(resultadosOrdenadosProvider);
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: margem),
      sliver: SliverList.separated(
        itemCount: praias.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, indice) => _Encontrada(praias[indice]),
      ),
    );
  }
}

class _Encontrada extends ConsumerWidget {
  const _Encontrada(this.encontrada);

  final PraiaEncontrada encontrada;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textos = AppLocalizations.of(context);
    final praia = encontrada.praia;
    final favorita = ref.watch(ehFavoritaProvider(praia));
    final localidade = ref.watch(
      pesquisaProvider.select((e) => e.centro?.localidade),
    );
    void mudarFavorita() => Acoes(context, ref).mudarFavorita(praia);
    return Deslizavel(
      chave: praia.id,
      favorita: favorita,
      aoMudarFavorita: mudarFavorita,
      aoNavegar: () => Acoes(context, ref).navegarAte(praia.coordenadas),
      child: CartaoDePraia(
        nome: praia.nome,
        tipo: praia.tipo,
        favorita: favorita,
        aoTocar: () => context.abrirPraia(praia, daPesquisa: true),
        aoMudarFavorita: mudarFavorita,
        linhas: [
          if (encontrada.tranquila)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Etiqueta.boa(textos.praiaTranquila),
            ),
          Text(textos.beachScoreDe(praia), style: Letra.destaque),
          Text(
            textos.qualidadeDaAguaClasse(textos.classeDaAgua(praia)),
            style: Letra.corpo,
          ),
          Text(
            textos.distanciaA(encontrada.distanciaKm, local: localidade),
            style: Letra.corpo,
          ),
          Text(
            textos.avaliacaoEVotos(
              praia.rating,
              praia.votos,
              certa: !praia.porConfirmar,
            ),
            style: Letra.corpo,
          ),
        ],
      ),
    );
  }
}
