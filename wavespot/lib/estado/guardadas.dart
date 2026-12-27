import 'package:collection/collection.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../dominio/guardadas.dart';
import '../dominio/praia.dart';
import 'dependencias.dart';

/// As favoritas, por ordem alfabética.
final favoritasProvider = StreamProvider<List<Favorita>>(
  (ref) => ref.watch(favoritasRepositorioProvider).observar(),
);

final ehFavoritaProvider = Provider.autoDispose.family<bool, Praia>(
  (ref, praia) => (ref.watch(favoritasProvider).value ?? const []).any(
    (favorita) => favorita.ehDe(praia),
  ),
);

/// As visitas, da mais recente para a mais antiga.
final visitasProvider = StreamProvider<List<Visita>>(
  (ref) => ref.watch(visitasRepositorioProvider).observar(),
);

final visitaProvider = Provider.autoDispose.family<Visita?, Praia>(
  (ref, praia) => (ref.watch(visitasProvider).value ?? const [])
      .firstWhereOrNull((visita) => visita.ehA(praia)),
);
