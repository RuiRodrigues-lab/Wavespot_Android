import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../dominio/link_favoritas.dart';
import 'catalogo.dart';
import 'guardadas.dart';

/// A lista de favoritas que veio num link, já reconhecida. `null` enquanto a
/// lista de praias não está lida.
final listaRecebidaProvider = Provider.autoDispose
    .family<ListaRecebida?, String>((ref, texto) {
      final catalogo = ref.watch(catalogoProvider).value;
      final favoritas = ref.watch(favoritasProvider).value;
      return catalogo == null || favoritas == null
          ? null
          : lerListaRecebida(texto, catalogo: catalogo, favoritas: favoritas);
    });
