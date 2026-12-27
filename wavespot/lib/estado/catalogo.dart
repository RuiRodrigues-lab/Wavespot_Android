import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../dados/praias_repositorio.dart';
import '../dominio/catalogo.dart';
import 'dependencias.dart';

/// A lista de praias que está a ser usada.
final catalogoProvider =
    AsyncNotifierProvider<CatalogoNotifier, CatalogoPraias>(
      CatalogoNotifier.new,
    );

class CatalogoNotifier extends AsyncNotifier<CatalogoPraias> {
  PraiasRepositorio get _praias => ref.read(praiasRepositorioProvider);

  @override
  Future<CatalogoPraias> build() =>
      ref.watch(praiasRepositorioProvider).carregar();

  /// Procura uma lista mais recente, sem tirar a atual do ecrã.
  Future<ResultadoDaAtualizacao> atualizar({bool forcar = false}) async {
    await ref.read(enderecosProvider).atualizar();
    final resultado = await _praias.atualizar(forcar: forcar);
    if (resultado == ResultadoDaAtualizacao.atualizadas) await _reler();
    return resultado;
  }

  /// Volta à lista que vem com a app.
  Future<void> repor() async {
    await _praias.repor();
    await _reler();
  }

  Future<void> _reler() async => state = AsyncData(await _praias.carregar());
}

/// Quando se verificou a lista pela última vez.
final ultimaVerificacaoProvider = StreamProvider<DateTime?>(
  (ref) => ref.watch(praiasRepositorioProvider).observarVerificacao(),
);
