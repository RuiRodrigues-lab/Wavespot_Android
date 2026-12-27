import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../componentes/linhas.dart';
import '../../dominio/geo.dart';
import '../../dominio/praia.dart';
import '../../estado/pesquisa.dart';
import '../../estado/posicao.dart';
import '../../l10n/gerado/app_localizations.dart';
import '../../tema/tema.dart';
import '../../textos/comuns.dart';
import '../../textos/praias.dart';
import 'avisos.dart';
import 'mapa_da_praia.dart';
import 'praias_perto.dart';
import 'tempo_da_praia.dart';
import 'topo.dart';
import 'visita_da_praia.dart';

/// Tudo o que se sabe sobre uma praia, de cima para baixo.
class PraiaNoDetalhe extends StatelessWidget {
  const PraiaNoDetalhe(this.praia, {required this.daPesquisa, super.key});

  final Praia praia;
  final bool daPesquisa;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.all(margem),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TopoDaPraia(praia),
        AvisosDoIpma(praia),
        const SizedBox(height: 16),
        IndicadoresDaPraia(praia),
        const SizedBox(height: 16),
        AcoesDaPraia(praia),
        const SizedBox(height: 16),
        _Dados(praia, daPesquisa: daPesquisa),
        const SizedBox(height: 16),
        TempoDaPraia(praia),
        const SizedBox(height: 16),
        MapaDaPraia(praia),
        const SizedBox(height: 16),
        VisitaDaPraia(praia),
        PraiasPerto(praia, daPesquisa: daPesquisa),
      ],
    ),
  );
}

class _Dados extends ConsumerWidget {
  const _Dados(this.praia, {required this.daPesquisa});

  final Praia praia;
  final bool daPesquisa;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textos = AppLocalizations.of(context);
    final centro = daPesquisa
        ? ref.watch(pesquisaProvider.select((e) => e.centro))
        : null;
    final desde = centro?.ponto ?? ref.watch(posicaoProvider);
    final local = centro?.localidade;
    return CartaoDeLinhas(
      linhas: [
        LinhaDeDados(textos.qualidadeDaAgua, textos.classeDaAgua(praia)),
        if (desde != null)
          LinhaDeDados(
            local == null ? textos.distancia : textos.distanciaAoLocal(local),
            '${textos.km(distanciaKm(desde, praia.coordenadas))} km',
          ),
        LinhaDeDados(textos.coordenadas, textos.coordenadasDe(praia)),
      ],
    );
  }
}
