import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../componentes/cabecalho.dart';
import '../../componentes/com_catalogo.dart';
import '../../componentes/ir_para_a_pesquisa.dart';
import '../../componentes/segmentado.dart';
import '../../dominio/guardadas.dart';
import '../../estado/dependencias.dart';
import '../../estado/mensagens.dart';
import '../../estado/posicao.dart';
import '../../l10n/gerado/app_localizations.dart';
import '../../rotas.dart';
import '../../tema/tema.dart';
import 'barra_de_anular.dart';
import 'cartao_da_lista_recebida.dart';
import 'lista_de_favoritas.dart';
import 'lista_de_visitas.dart';

/// "As minhas praias": as favoritas e as visitadas, guardadas neste telefone.
class FavoritosEcra extends ConsumerStatefulWidget {
  const FavoritosEcra({this.lista, super.key});

  /// Favoritas que alguém partilhou por link. É texto não confiável.
  final String? lista;

  @override
  ConsumerState<FavoritosEcra> createState() => _FavoritosEcraState();
}

class _FavoritosEcraState extends ConsumerState<FavoritosEcra> {
  bool _verVisitadas = false;
  bool _aVista = false;
  Favorita? _removida;

  /// Ao entrar no ecrã atualiza as distâncias, mas só se o telefone já deu a
  /// posição antes. Este ecrã nunca pede a permissão do GPS sozinho.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final aVista = TickerMode.valuesOf(context).enabled;
    if (aVista && !_aVista) {
      final posicao = ref.read(posicaoProvider.notifier);
      unawaited(Future.microtask(posicao.refrescar));
    }
    _aVista = aVista;
  }

  @override
  void didUpdateWidget(FavoritosEcra anterior) {
    super.didUpdateWidget(anterior);
    if (widget.lista != null && widget.lista != anterior.lista) {
      _verVisitadas = false;
    }
  }

  Future<void> _remover(Favorita favorita) async {
    final textos = AppLocalizations.of(context);
    final mensagens = ref.read(mensagemProvider.notifier);
    try {
      await ref.read(favoritasRepositorioProvider).remover(favorita);
      if (mounted) setState(() => _removida = favorita);
    } on Exception {
      mensagens.mostrar(
        textos.naoFoiPossivelRemoverAPraiaDosFavoritos,
        TipoDeMensagem.erro,
      );
    }
  }

  Future<void> _anular(Favorita favorita) async {
    final textos = AppLocalizations.of(context);
    final mensagens = ref.read(mensagemProvider.notifier);
    setState(() => _removida = null);
    try {
      await ref.read(favoritasRepositorioProvider).repor(favorita);
    } on Exception {
      if (mounted) setState(() => _removida = favorita);
      mensagens.mostrar(
        textos.naoFoiPossivelGuardarAAlteracaoTenteDe,
        TipoDeMensagem.erro,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final textos = AppLocalizations.of(context);
    final lista = widget.lista;
    final removida = _removida;
    return Scaffold(
      appBar: Cabecalho(
        textos.asMinhasPraias,
        aDireita: const IrParaAPesquisa(),
      ),
      body: ComCatalogo(
        construir: (context, catalogo) => Column(
          children: [
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.all(margem),
                    sliver: SliverList.list(
                      children: [
                        if (lista != null) ...[
                          CartaoDaListaRecebida(
                            lista,
                            aoFechar: () => context.go(Rotas.favoritos),
                          ),
                          const SizedBox(height: 16),
                        ],
                        Segmentado(
                          descricao: textos.asMinhasPraias,
                          opcoes: [
                            (false, textos.favoritas),
                            (true, textos.visitadas),
                          ],
                          escolhida: _verVisitadas,
                          aoEscolher: (visitadas) =>
                              setState(() => _verVisitadas = visitadas),
                        ),
                      ],
                    ),
                  ),
                  if (_verVisitadas)
                    ListaDeVisitas(catalogo)
                  else
                    ListaDeFavoritas(catalogo, aoRemover: _remover),
                  const SliverToBoxAdapter(child: SizedBox(height: margem)),
                ],
              ),
            ),
            if (removida != null)
              BarraDeAnular(
                key: ValueKey(removida),
                texto: textos.praiaFoiRemovida(removida.nome),
                aoAnular: () => _anular(removida),
                aoFechar: () => setState(() => _removida = null),
              ),
          ],
        ),
      ),
    );
  }
}
