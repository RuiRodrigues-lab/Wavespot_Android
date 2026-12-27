import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../dados/cliente_json.dart';
import '../dominio/geo.dart';
import '../dominio/previsao.dart';
import 'dependencias.dart';
import 'guardadas.dart';
import 'hoje.dart';

/// O tempo de agora em cada favorita, num só pedido. Sem internet fica vazio e
/// a linha do tempo não aparece.
final tempoDasFavoritasProvider =
    FutureProvider.autoDispose<Map<Coordenadas, CondicoesTempo>>((ref) async {
      ref.watch(hojeProvider);
      final favoritas = await ref.watch(favoritasProvider.future);
      final sitios = {for (final f in favoritas) f.coordenadas}.toList();
      try {
        final tempos = await ref
            .watch(tempoRepositorioProvider)
            .dasPraias(sitios);
        return Map.fromIterables(sitios, tempos);
      } on FalhaDoServico {
        return const {};
      }
    });
