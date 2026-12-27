import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../../configuracao.dart';
import '../../dominio/geo.dart';
import '../../estado/dependencias.dart';
import '../../l10n/gerado/app_localizations.dart';
import '../../tema/cores.dart';
import '../../tema/tema.dart';
import '../acoes.dart';

final direitosDoOpenStreetMap = Uri.parse(
  'https://www.openstreetmap.org/copyright',
);

const double zoomMinimo = 5;
const double zoomMaximo = 18;

extension PontoNoMapa on Coordenadas {
  LatLng get noMapa => LatLng(latitude, longitude);
}

/// O fundo do OpenStreetMap. Sem internet o mapa fica cinzento, mas com os
/// marcadores.
class FundoDoMapa extends ConsumerStatefulWidget {
  const FundoDoMapa({super.key});

  @override
  ConsumerState<FundoDoMapa> createState() => _FundoDoMapaState();
}

class _FundoDoMapaState extends ConsumerState<FundoDoMapa> {
  late final TileProvider _mosaicos;

  @override
  void initState() {
    super.initState();
    _mosaicos = ref.read(mosaicosProvider)();
  }

  @override
  Widget build(BuildContext context) => TileLayer(
    urlTemplate: ref.watch(enderecosProvider).mosaicos,
    userAgentPackageName: Configuracao.identificador,
    tileProvider: _mosaicos,
    maxNativeZoom: 19,
  );
}

/// Quem fez o mapa. Tem de estar sempre à vista.
class DireitosDoMapa extends ConsumerWidget {
  const DireitosDoMapa({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => Align(
    alignment: Alignment.bottomRight,
    child: Semantics(
      link: true,
      child: GestureDetector(
        onTap: () => Acoes(context, ref).abrir(direitosDoOpenStreetMap),
        child: const ColoredBox(
          color: Color(0xd9ffffff),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 6, vertical: 3),
            child: Text(
              '© OpenStreetMap',
              textScaler: TextScaler.noScaling,
              style: TextStyle(fontSize: 11, color: Cores.primaria),
            ),
          ),
        ),
      ),
    ),
  );
}

/// Botões + e −, para quem não pode ou não quer usar dois dedos.
class BotoesDeZoom extends StatelessWidget {
  const BotoesDeZoom({super.key});

  @override
  Widget build(BuildContext context) {
    final textos = AppLocalizations.of(context);
    final camara = MapCamera.of(context);
    final mapa = MapController.of(context);
    void mudar(int passos) => mapa.move(
      camara.center,
      (camara.zoom.round() + passos).clamp(zoomMinimo, zoomMaximo).toDouble(),
    );
    return Align(
      alignment: Alignment.topLeft,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Material(
          color: Cores.cartao,
          clipBehavior: Clip.antiAlias,
          shape: const RoundedRectangleBorder(
            borderRadius: Cantos.pequeno,
            side: BorderSide(color: Color(0xffa1a1aa)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: camara.zoom < zoomMaximo ? () => mudar(1) : null,
                icon: Icon(Icons.add, semanticLabel: textos.aproximarOMapa),
              ),
              const SizedBox(width: 32, child: Divider()),
              IconButton(
                onPressed: camara.zoom > zoomMinimo ? () => mudar(-1) : null,
                icon: Icon(Icons.remove, semanticLabel: textos.afastarOMapa),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
