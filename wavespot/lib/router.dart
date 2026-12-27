import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'componentes/barra_de_baixo.dart';
import 'dominio/link_praia.dart';
import 'ecras/detalhe/detalhe_ecra.dart';
import 'ecras/favoritos/favoritos_ecra.dart';
import 'ecras/informacao/informacao_ecra.dart';
import 'ecras/pesquisar/pesquisar_ecra.dart';
import 'rotas.dart';

/// Pasta dos links antigos: `/WaveSpot/DetalhePraia`.
const _pastaAntiga = '/wavespot';

final routerProvider = Provider<GoRouter>((ref) {
  final router = criarRouter();
  ref.onDispose(router.dispose);
  return router;
});

GoRouter criarRouter({String inicial = Rotas.pesquisar}) => GoRouter(
  initialLocation: inicial,
  redirect: (_, estado) => _caminhoDaApp(estado.uri),
  // Um endereço que não se percebe nunca deixa o ecrã em branco.
  errorBuilder: (_, _) => const DetalheEcra(link: null),
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (_, _, separadores) => Scaffold(
        body: separadores,
        bottomNavigationBar: BarraDeBaixo(
          ativo: separadores.currentIndex,
          aoEscolher: separadores.goBranch,
        ),
      ),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Rotas.pesquisar,
              builder: (_, _) => const PesquisarEcra(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Rotas.favoritos,
              builder: (_, estado) =>
                  FavoritosEcra(lista: estado.uri.queryParameters[Rotas.lista]),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Rotas.informacao,
              builder: (_, _) => const InformacaoEcra(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: Rotas.detalhe,
      builder: (_, estado) => DetalheEcra(
        link: LinkPraia.ler(estado.uri.queryParameters),
        daPesquisa: Rotas.veioDaPesquisa(estado.uri),
      ),
    ),
  ],
);

/// Troca o endereço de um link pelo da app: tira a pasta antiga e acerta as
/// maiúsculas. Devolve `null` quando já está certo.
String? _caminhoDaApp(Uri endereco) {
  var caminho = endereco.path;
  final semPasta = caminho.toLowerCase();
  if (semPasta == _pastaAntiga || semPasta.startsWith('$_pastaAntiga/')) {
    caminho = caminho.substring(_pastaAntiga.length);
  }
  if (caminho.length > 1 && caminho.endsWith('/')) {
    caminho = caminho.substring(0, caminho.length - 1);
  }
  if (caminho.isEmpty || caminho == '/') return Rotas.pesquisar;
  for (final rota in const [...Rotas.separadores, Rotas.detalhe]) {
    if (rota.toLowerCase() == caminho.toLowerCase()) caminho = rota;
  }
  if (caminho == endereco.path) return null;
  return endereco.hasQuery ? '$caminho?${endereco.query}' : caminho;
}
