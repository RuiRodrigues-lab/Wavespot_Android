import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../componentes/acoes.dart';
import '../../componentes/caixas.dart';
import '../../componentes/cartao.dart';
import '../../componentes/mapa/fundo_do_mapa.dart';
import '../../componentes/mapa/pino.dart';
import '../../dominio/agrupamento.dart';
import '../../dominio/geo.dart';
import '../../dominio/pesquisa.dart';
import '../../dominio/sessao_pesquisa.dart';
import '../../estado/dependencias.dart';
import '../../estado/pesquisa.dart';
import '../../l10n/gerado/app_localizations.dart';
import '../../rotas.dart';
import '../../tema/cores.dart';
import '../../tema/letra.dart';
import '../../tema/tema.dart';
import '../../textos/praias.dart';

/// As praias da pesquisa no mapa, com a legenda por baixo.
class MapaDosResultados extends ConsumerWidget {
  const MapaDosResultados({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textos = AppLocalizations.of(context);
    final (centro, criterios) = ref.watch(
      pesquisaProvider.select((e) => (e.centro, e.criterios)),
    );
    if (centro == null) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (ref.watch(semRedeProvider).value ?? false)
          Padding(
            padding: const EdgeInsets.fromLTRB(margem, 0, margem, 12),
            child: CaixaDeAviso(textos.semInternetOFundoDoMapaPodeNao2),
          ),
        SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.55,
          // Outra pesquisa é outro mapa, que volta a enquadrar as praias.
          child: _Mapa(
            key: ValueKey((centro, criterios)),
            praias: ref.watch(resultadosProvider),
            centro: centro,
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(margem, 12, margem, 0),
          child: _Legenda(centro.localidade ?? textos.aSuaPosicao),
        ),
      ],
    );
  }
}

class _Mapa extends ConsumerStatefulWidget {
  const _Mapa({required this.praias, required this.centro, super.key});

  final List<PraiaEncontrada> praias;
  final CentroPesquisa centro;

  @override
  ConsumerState<_Mapa> createState() => _MapaState();
}

class _MapaState extends ConsumerState<_Mapa> {
  final _mapa = MapController();
  late final PesquisaNotifier _pesquisa;
  late final VistaDoMapa? _inicial;
  PraiaEncontrada? _aberta;
  Timer? _guardar;
  VistaDoMapa? _porGuardar;

  @override
  void initState() {
    super.initState();
    _pesquisa = ref.read(pesquisaProvider.notifier);
    _inicial = _pesquisa.vistaDoMapa;
  }

  @override
  void dispose() {
    _guardar?.cancel();
    if (_porGuardar case final vista?) _pesquisa.guardarVistaDoMapa(vista);
    _mapa.dispose();
    super.dispose();
  }

  /// Guarda o que o mapa mostra quando ele para, e não a cada passo.
  void _aoMover(MapCamera camara, {required bool pelaPessoa}) {
    _porGuardar = VistaDoMapa(
      Coordenadas(camara.center.latitude, camara.center.longitude),
      camara.zoom,
    );
    _guardar?.cancel();
    _guardar = Timer(const Duration(milliseconds: 400), () {
      if (_porGuardar case final vista?) _pesquisa.guardarVistaDoMapa(vista);
      _porGuardar = null;
    });
  }

  void _abrirGrupo(List<PraiaEncontrada> praias) {
    final zoom = _mapa.camera.zoom.floorToDouble();
    final ajustada = CameraFit.coordinates(
      coordinates: [for (final p in praias) p.praia.coordenadas.noMapa],
      padding: const EdgeInsets.all(30),
      maxZoom: zoomSemGrupos.toDouble(),
      forceIntegerZoomLevel: true,
    ).fit(_mapa.camera);
    // Avança sempre, mesmo que as praias já coubessem.
    _mapa.move(
      ajustada.center,
      math.min(math.max(ajustada.zoom, zoom + 1), zoomSemGrupos.toDouble()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final inicial = _inicial;
    final centro = widget.centro.ponto.noMapa;
    return Stack(
      children: [
        FlutterMap(
          mapController: _mapa,
          options: MapOptions(
            initialCenter: inicial?.centro.noMapa ?? centro,
            initialZoom: inicial?.zoom ?? 11,
            initialCameraFit: inicial != null
                ? null
                : CameraFit.coordinates(
                    coordinates: [
                      centro,
                      for (final p in widget.praias) p.praia.coordenadas.noMapa,
                    ],
                    padding: const EdgeInsets.all(24),
                    maxZoom: 13,
                    forceIntegerZoomLevel: true,
                  ),
            minZoom: zoomMinimo,
            maxZoom: zoomMaximo,
            interactionOptions: const InteractionOptions(
              flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
            ),
            backgroundColor: Cores.borda,
            onTap: (_, _) => setState(() => _aberta = null),
            onPositionChanged: (camara, pelaPessoa) =>
                _aoMover(camara, pelaPessoa: pelaPessoa),
          ),
          children: [
            const FundoDoMapa(),
            _Marcadores(
              praias: widget.praias,
              aoAbrirPraia: (praia) => setState(() => _aberta = praia),
              aoAbrirGrupo: _abrirGrupo,
            ),
            MarkerLayer(
              markers: [
                Marker(
                  point: centro,
                  width: Pino.tamanho.width,
                  height: Pino.tamanho.height,
                  alignment: Alignment.topCenter,
                  child: IgnorePointer(
                    child: Semantics(
                      label:
                          widget.centro.localidade ??
                          AppLocalizations.of(context).aSuaPosicao,
                      child: const Pino(TipoDePino.centro),
                    ),
                  ),
                ),
              ],
            ),
            const BotoesDeZoom(),
            const DireitosDoMapa(),
          ],
        ),
        if (_aberta case final aberta?)
          Positioned(
            left: 8,
            right: 8,
            bottom: 28,
            child: _CartaoNoMapa(
              aberta,
              aoFechar: () => setState(() => _aberta = null),
            ),
          ),
      ],
    );
  }
}

/// Os pinos, juntando os que ficariam uns em cima dos outros.
class _Marcadores extends StatefulWidget {
  const _Marcadores({
    required this.praias,
    required this.aoAbrirPraia,
    required this.aoAbrirGrupo,
  });

  final List<PraiaEncontrada> praias;
  final ValueChanged<PraiaEncontrada> aoAbrirPraia;
  final ValueChanged<List<PraiaEncontrada>> aoAbrirGrupo;

  @override
  State<_Marcadores> createState() => _MarcadoresState();
}

class _MarcadoresState extends State<_Marcadores> {
  int? _zoom;
  List<List<PraiaEncontrada>> _grupos = const [];

  /// Só muda quando se passa de um nível de zoom para outro, e não a cada
  /// movimento do mapa.
  void _agrupar(MapCamera camara) {
    final zoom = camara.zoom.floor();
    if (zoom == _zoom) return;
    _zoom = zoom;
    if (zoom >= zoomSemGrupos) {
      _grupos = [
        for (final praia in widget.praias) [praia],
      ];
      return;
    }
    _grupos = [
      for (final grupo in agruparPorDistancia(widget.praias, (praia) {
        final ponto = camara.projectAtZoom(
          praia.praia.coordenadas.noMapa,
          zoom.toDouble(),
        );
        return math.Point(ponto.dx, ponto.dy);
      }))
        grupo.itens,
    ];
  }

  @override
  Widget build(BuildContext context) {
    _agrupar(MapCamera.of(context));
    return MarkerLayer(
      markers: [
        for (final grupo in _grupos)
          grupo.length == 1 ? _praia(grupo.single) : _grupo(context, grupo),
      ],
    );
  }

  Marker _praia(PraiaEncontrada encontrada) => Marker(
    key: ValueKey(encontrada.praia.id),
    point: encontrada.praia.coordenadas.noMapa,
    // O pino é estreito: a zona de toque é mais larga do que o desenho.
    width: ladoDoToque,
    height: ladoDoToque,
    alignment: Alignment.topCenter,
    child: Semantics(
      button: true,
      label: encontrada.praia.nome,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => widget.aoAbrirPraia(encontrada),
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Pino(
            encontrada.tranquila ? TipoDePino.tranquila : TipoDePino.praia,
          ),
        ),
      ),
    ),
  );

  Marker _grupo(BuildContext context, List<PraiaEncontrada> grupo) {
    var (latitude, longitude) = (0.0, 0.0);
    for (final encontrada in grupo) {
      latitude += encontrada.praia.coordenadas.latitude / grupo.length;
      longitude += encontrada.praia.coordenadas.longitude / grupo.length;
    }
    return Marker(
      key: ValueKey((grupo.first.praia.id, grupo.length)),
      point: Coordenadas(latitude, longitude).noMapa,
      width: ladoDoToque,
      height: ladoDoToque,
      child: Semantics(
        button: true,
        label: AppLocalizations.of(context).grupoDePraias(grupo.length),
        excludeSemantics: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => widget.aoAbrirGrupo(grupo),
          child: Center(child: CirculoDeGrupo(grupo.length)),
        ),
      ),
    );
  }
}

/// A praia tocada, por cima do mapa.
class _CartaoNoMapa extends ConsumerWidget {
  const _CartaoNoMapa(this.encontrada, {required this.aoFechar});

  final PraiaEncontrada encontrada;
  final VoidCallback aoFechar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textos = AppLocalizations.of(context);
    final praia = encontrada.praia;
    final localidade = ref.watch(
      pesquisaProvider.select((e) => e.centro?.localidade),
    );
    return Semantics(
      container: true,
      liveRegion: true,
      child: Cartao(
        elevacao: 4,
        margemInterior: const EdgeInsets.fromLTRB(margem, 4, 4, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(praia.nome, style: Letra.titulo),
                  ),
                ),
                IconButton(
                  onPressed: aoFechar,
                  icon: Icon(Icons.close, semanticLabel: textos.fechar),
                ),
              ],
            ),
            if (encontrada.tranquila)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Etiqueta.boa(textos.praiaTranquila),
              ),
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Text(
                '${textos.beachScoreSozinho(praia)} · '
                '${textos.distanciaA(encontrada.distanciaKm, local: localidade)}',
                style: Letra.corpo,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton(
                  onPressed: () =>
                      Acoes(context, ref).navegarAte(praia.coordenadas),
                  child: Text(textos.navegar),
                ),
                FilledButton(
                  onPressed: () => context.abrirPraia(praia, daPesquisa: true),
                  child: Text(textos.verDetalhes),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Legenda extends StatelessWidget {
  const _Legenda(this.centro);

  final String centro;

  @override
  Widget build(BuildContext context) {
    final textos = AppLocalizations.of(context);
    const escala = 0.5;
    return Wrap(
      spacing: 16,
      runSpacing: 8,
      children: [
        for (final (simbolo, texto) in [
          (const Pino(TipoDePino.centro, escala: escala), centro),
          (const Pino(TipoDePino.praia, escala: escala), textos.legendaPraia),
          (
            const Pino(TipoDePino.tranquila, escala: escala),
            textos.praiaTranquila,
          ),
          (const CirculoDeGrupo(5, lado: 20), textos.legendaVariasPraias),
        ])
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ExcludeSemantics(child: simbolo),
              const SizedBox(width: 6),
              Flexible(child: Text(texto, style: Letra.legenda)),
            ],
          ),
      ],
    );
  }
}
