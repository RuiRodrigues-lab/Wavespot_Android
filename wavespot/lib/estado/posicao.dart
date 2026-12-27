import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../dominio/geo.dart';
import 'dependencias.dart';

/// A última posição conhecida da pessoa, ou `null`.
///
/// Serve só para calcular distâncias no telefone: nunca a dar a um serviço.
final posicaoProvider = NotifierProvider<PosicaoNotifier, Coordenadas?>(
  PosicaoNotifier.new,
);

class PosicaoNotifier extends Notifier<Coordenadas?> {
  @override
  Coordenadas? build() => ref.watch(preferenciasProvider).ultimaPosicao;

  /// Lê a posição e, se for preciso, pede a permissão.
  Future<Coordenadas?> pedir() async =>
      _guardar(await ref.read(localizacaoProvider).pedir());

  /// Lê a posição só se a pessoa já a deu antes e a permissão ainda valer.
  Future<void> refrescar() async {
    if (state == null) return;
    await _guardar(await ref.read(localizacaoProvider).lerSePermitido());
  }

  Future<void> esquecer() async {
    state = null;
    await ref.read(preferenciasProvider).esquecerPosicao();
  }

  Future<Coordenadas?> _guardar(Coordenadas? posicao) async {
    if (posicao != null) {
      state = posicao;
      await ref.read(preferenciasProvider).guardarPosicao(posicao);
    }
    return posicao;
  }
}
