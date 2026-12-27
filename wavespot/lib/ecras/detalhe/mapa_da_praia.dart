import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../componentes/caixas.dart';
import '../../componentes/mapa/fundo_do_mapa.dart';
import '../../componentes/mapa/pino.dart';
import '../../dominio/praia.dart';
import '../../estado/catalogo.dart';
import '../../estado/dependencias.dart';
import '../../l10n/gerado/app_localizations.dart';
import '../../tema/cores.dart';
import '../../tema/letra.dart';
import '../../tema/tema.dart';

/// Onde fica a praia. Só se move com dois dedos, para a página poder deslizar
/// por cima dele.
class MapaDaPraia extends ConsumerWidget {
  const MapaDaPraia(this.praia, {super.key});

  final Praia praia;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textos = AppLocalizations.of(context);
    final tranquila = ref.watch(
      catalogoProvider.select((c) => c.value?.ehTranquila(praia) ?? false),
    );
    final ponto = praia.coordenadas.noMapa;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (ref.watch(semRedeProvider).value ?? false) ...[
          CaixaDeAviso(textos.semInternetOFundoDoMapaPodeNao),
          const SizedBox(height: 12),
        ],
        Container(
          height: 220,
          clipBehavior: Clip.antiAlias,
          decoration: const BoxDecoration(borderRadius: Cantos.imagem),
          foregroundDecoration: BoxDecoration(
            borderRadius: Cantos.imagem,
            border: Border.all(color: Cores.borda),
          ),
          child: FlutterMap(
            options: MapOptions(
              initialCenter: ponto,
              initialZoom: 14,
              minZoom: zoomMinimo,
              maxZoom: zoomMaximo,
              backgroundColor: Cores.borda,
              interactionOptions: const InteractionOptions(
                flags:
                    InteractiveFlag.pinchZoom |
                    InteractiveFlag.pinchMove |
                    InteractiveFlag.doubleTapZoom,
              ),
            ),
            children: [
              const FundoDoMapa(),
              MarkerLayer(
                markers: [
                  Marker(
                    point: ponto,
                    width: Pino.tamanho.width,
                    height: Pino.tamanho.height,
                    alignment: Alignment.topCenter,
                    child: Semantics(
                      label: praia.nome,
                      child: Pino(
                        tranquila ? TipoDePino.tranquila : TipoDePino.praia,
                      ),
                    ),
                  ),
                ],
              ),
              const BotoesDeZoom(),
              const DireitosDoMapa(),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Text(textos.paraMoverOMapaUseDoisDedos, style: Letra.nota),
      ],
    );
  }
}
