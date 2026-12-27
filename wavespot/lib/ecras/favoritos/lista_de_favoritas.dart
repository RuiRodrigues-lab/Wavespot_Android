import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../componentes/acoes.dart';
import '../../componentes/caixas.dart';
import '../../componentes/cartao_de_praia.dart';
import '../../componentes/deslizavel.dart';
import '../../configuracao.dart';
import '../../dominio/catalogo.dart';
import '../../dominio/geo.dart';
import '../../dominio/guardadas.dart';
import '../../dominio/link_favoritas.dart';
import '../../estado/guardadas.dart';
import '../../estado/mensagens.dart';
import '../../estado/posicao.dart';
import '../../estado/tempo_favoritas.dart';
import '../../l10n/gerado/app_localizations.dart';
import '../../rotas.dart';
import '../../tema/letra.dart';
import '../../tema/tema.dart';
import '../../textos/comuns.dart';
import '../../textos/praias.dart';
import '../../textos/tempo.dart';

/// As praias favoritas, por ordem alfabética.
class ListaDeFavoritas extends ConsumerWidget {
  const ListaDeFavoritas(this.catalogo, {required this.aoRemover, super.key});

  final CatalogoPraias catalogo;
  final ValueChanged<Favorita> aoRemover;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoritas = ref.watch(favoritasProvider).value;
    if (favoritas == null) return const SliverToBoxAdapter();
    if (favoritas.isEmpty) {
      return SliverToBoxAdapter(
        child: EstadoVazio(
          AppLocalizations.of(context)
              .aindaNaoAdicionouNenhumaPraiaAosFavoritos,
        ),
      );
    }
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: margem),
      sliver: SliverList.separated(
        itemCount: favoritas.length + 1,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, indice) => indice == 0
            ? _AcoesDaLista(favoritas)
            : _Cartao(
                favoritas[indice - 1],
                catalogo: catalogo,
                aoRemover: () => aoRemover(favoritas[indice - 1]),
              ),
      ),
    );
  }
}

class _AcoesDaLista extends ConsumerWidget {
  const _AcoesDaLista(this.favoritas);

  final List<Favorita> favoritas;

  Future<void> _mostrarDistancias(BuildContext context, WidgetRef ref) async {
    final textos = AppLocalizations.of(context);
    final mensagens = ref.read(mensagemProvider.notifier);
    if (await ref.read(posicaoProvider.notifier).pedir() == null) {
      mensagens.mostrar(
        textos.naoFoiPossivelSaberOndeEstaVerifiqueSe,
        TipoDeMensagem.aviso,
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textos = AppLocalizations.of(context);
    final levadas = favoritas.take(maximoDePraiasNoLink).toList();
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 12,
      runSpacing: 4,
      children: [
        Builder(
          builder: (botao) => OutlinedButton.icon(
            onPressed: () => Acoes(context, ref).partilhar(
              texto: levadas.length == 1
                  ? textos.partilhaUmaFavorita(levadas.single.nome)
                  : textos.partilhaVariasFavoritas(levadas.length),
              link: enderecoDasFavoritas(
                Uri.parse(Configuracao.baseDosLinks),
                levadas,
              ),
              copiado: textos.linkCopiadoCom(levadas.length),
              falhou: textos.naoFoiPossivelPartilharAsFavoritas,
              origem: sitioNoEcra(botao),
            ),
            icon: const Icon(Icons.share, size: 18),
            label: Text(textos.partilharAsFavoritas),
          ),
        ),
        if (ref.watch(posicaoProvider) == null)
          TextButton(
            onPressed: () => _mostrarDistancias(context, ref),
            child: Text(textos.mostrarADistanciaACadaPraia),
          ),
      ],
    );
  }
}

class _Cartao extends ConsumerWidget {
  const _Cartao(
    this.favorita, {
    required this.catalogo,
    required this.aoRemover,
  });

  final Favorita favorita;
  final CatalogoPraias catalogo;
  final VoidCallback aoRemover;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textos = AppLocalizations.of(context);
    final posicao = ref.watch(posicaoProvider);
    final tempo = ref.watch(
      tempoDasFavoritasProvider.select((t) => t.value?[favorita.coordenadas]),
    );
    // Os valores de hoje são os da lista. Os guardados com a favorita servem
    // para quando a praia já lá não está.
    final praia = favorita.praiaEm(catalogo);
    final beachScore = praia == null
        ? 'BeachScore: ${textos.beachScore(favorita.beachScore)}'
        : textos.beachScoreDe(praia);
    return Deslizavel(
      chave: favorita.id ?? favorita,
      favorita: true,
      aoMudarFavorita: aoRemover,
      aoNavegar: () => Acoes(context, ref).navegarAte(favorita.coordenadas),
      child: CartaoDePraia(
        nome: favorita.nome,
        tipo: favorita.tipo,
        favorita: true,
        aoMudarFavorita: aoRemover,
        aoTocar: () => praia == null
            ? ref
                  .read(mensagemProvider.notifier)
                  .mostrar(
                    textos.estaPraiaJaNaoEstaNaListaAtualize2,
                    TipoDeMensagem.aviso,
                  )
            : context.abrirPraia(praia),
        linhas: [
          Text(
            [
              beachScore,
              if (posicao != null)
                textos.aKm(
                  textos.km(distanciaKm(posicao, favorita.coordenadas)),
                ),
            ].join(' · '),
            style: Letra.destaque,
          ),
          Text(
            [
              textos.tipo(favorita.tipo),
              if (praia != null) textos.aguaClasse(textos.classeDaAgua(praia)),
            ].join(' · '),
            style: Letra.corpo,
          ),
          Text(
            textos.avaliacaoEVotos(
              praia?.rating ?? favorita.rating,
              praia?.votos ?? favorita.votos,
              certa: !(praia?.porConfirmar ?? false),
            ),
            style: Letra.corpo,
          ),
          if (tempo != null)
            Text(
              textos.tempoAgora(textos.tempoComVento(tempo)),
              style: Letra.legenda,
            ),
        ],
      ),
    );
  }
}
