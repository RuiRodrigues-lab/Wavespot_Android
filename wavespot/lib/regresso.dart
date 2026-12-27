import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'dominio/regresso.dart';
import 'estado/dependencias.dart';
import 'estado/detalhe.dart';
import 'estado/hoje.dart';
import 'estado/pesquisa.dart';
import 'estado/tempo_favoritas.dart';

/// Volta a pedir o tempo quando passam 30 minutos ou muda o dia, ao regressar à
/// app ou com ela aberta.
class VigiarRegresso extends ConsumerStatefulWidget {
  const VigiarRegresso({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<VigiarRegresso> createState() => _VigiarRegressoState();
}

class _VigiarRegressoState extends ConsumerState<VigiarRegresso> {
  late final VigiaDoRegresso _vigia;
  late final AppLifecycleListener _ciclo;
  Timer? _relogio;

  @override
  void initState() {
    super.initState();
    _vigia = VigiaDoRegresso(ref.read(relogioProvider)());
    _ciclo = AppLifecycleListener(
      onResume: () {
        _ver();
        _ligarRelogio();
      },
      onHide: () => _relogio?.cancel(),
    );
    _ligarRelogio();
  }

  @override
  void dispose() {
    _relogio?.cancel();
    _ciclo.dispose();
    super.dispose();
  }

  void _ligarRelogio() {
    _relogio?.cancel();
    _relogio = Timer.periodic(const Duration(seconds: 60), (_) => _ver());
  }

  void _ver() {
    final diasPassados = _vigia.ver(ref.read(relogioProvider)());
    if (diasPassados == null) return;
    // Num dia novo isto basta: tudo o que depende do dia volta a ser pedido.
    if (diasPassados > 0) ref.read(hojeProvider.notifier).acertar();
    ref
      ..invalidate(condicoesProvider)
      ..invalidate(avisosProvider)
      ..invalidate(sugestoesProvider)
      ..invalidate(tempoDasFavoritasProvider);
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
