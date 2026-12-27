import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../componentes/cartao.dart';
import '../../componentes/linhas.dart';
import '../../dominio/geo.dart';
import '../../dominio/praia.dart';
import '../../estado/catalogo.dart';
import '../../l10n/gerado/app_localizations.dart';
import '../../rotas.dart';
import '../../tema/letra.dart';
import '../../textos/comuns.dart';
import '../../textos/praias.dart';

/// Até cinco praias num raio de 50 km.
class PraiasPerto extends ConsumerWidget {
  const PraiasPerto(this.praia, {required this.daPesquisa, super.key});

  final Praia praia;
  final bool daPesquisa;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final perto = ref.watch(catalogoProvider).value?.pertoDe(praia) ?? const [];
    if (perto.isEmpty) return const SizedBox.shrink();
    final textos = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 24),
        TituloDeCartao(textos.praiasPertoDesta),
        for (final vizinha in perto) ...[
          const SizedBox(height: 8),
          Semantics(
            button: true,
            child: Cartao(
              aoTocar: () =>
                  context.abrirPraia(vizinha, daPesquisa: daPesquisa),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(vizinha.nome, style: Letra.corpoForte),
                        Text(
                          '${textos.aKm(textos.km(distanciaKm(praia.coordenadas, vizinha.coordenadas)))}'
                          ' · ${textos.beachScoreSeguido(vizinha)}',
                          style: Letra.legenda,
                        ),
                        Text(
                          textos.aguaClasse(textos.classeDaAgua(vizinha)),
                          style: Letra.legenda,
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
