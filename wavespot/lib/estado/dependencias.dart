/// Liga as interfaces às implementações. É o único sítio que as escolhe, e o
/// que os testes trocam.
library;

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../dados/avisos_repositorio.dart';
import '../dados/base_dados.dart';
import '../dados/cliente_json.dart';
import '../dados/enderecos.dart';
import '../dados/favoritas_repositorio.dart';
import '../dados/fonte_praias.dart';
import '../dados/ipma_api.dart';
import '../dados/open_meteo_api.dart';
import '../dados/praias_repositorio.dart';
import '../dados/preferencias.dart';
import '../dados/tempo_repositorio.dart';
import '../dados/visitas_repositorio.dart';
import '../servicos/localizacao.dart';
import '../servicos/outras_apps.dart';
import '../servicos/partilha.dart';

/// Abertas em `main`, antes do primeiro ecrã.
final preferenciasProvider = Provider<Preferencias>(
  (_) => throw UnimplementedError('dar as preferências ao ProviderScope'),
);

final relogioProvider = Provider<DateTime Function()>((_) => DateTime.now);

final clienteHttpProvider = Provider<http.Client>((ref) {
  final cliente = http.Client();
  ref.onDispose(cliente.close);
  return cliente;
});

final baseDadosProvider = Provider<BaseDados>((ref) {
  final bd = BaseDados();
  ref.onDispose(bd.close);
  return bd;
});

final localizacaoProvider = Provider<Localizacao>(
  (_) => const LocalizacaoDoTelefone(),
);

final partilhaProvider = Provider<Partilha>((_) => const PartilhaDoTelefone());

final outrasAppsProvider = Provider<OutrasApps>(
  (_) => const OutrasAppsDoTelefone(),
);

/// Se o telefone está sem rede. Enquanto não se sabe, conta como tendo.
final semRedeProvider = StreamProvider<bool>((_) async* {
  bool semRede(List<ConnectivityResult> ligacoes) =>
      ligacoes.every((ligacao) => ligacao == ConnectivityResult.none);
  final rede = Connectivity();
  yield semRede(await rede.checkConnectivity());
  yield* rede.onConnectivityChanged.map(semRede);
});

/// Um fornecedor novo por mapa, porque cada mapa fecha o seu.
final mosaicosProvider = Provider<TileProvider Function()>(
  (_) => NetworkTileProvider.new,
);

final _clienteJsonProvider = Provider(
  (ref) => ClienteJson(ref.watch(clienteHttpProvider)),
);

final enderecosProvider = Provider(
  (ref) => Enderecos(
    ref.watch(preferenciasProvider),
    ref.watch(_clienteJsonProvider),
  ),
);

final praiasRepositorioProvider = Provider((ref) {
  final enderecos = ref.watch(enderecosProvider);
  return PraiasRepositorio(
    ref.watch(baseDadosProvider),
    incluida: FonteIncluida(rootBundle),
    remota: () => switch (enderecos.praias) {
      final endereco? => FonteHttp(ref.read(_clienteJsonProvider), endereco),
      null => null,
    },
    relogio: ref.watch(relogioProvider),
  );
});

final favoritasRepositorioProvider = Provider(
  (ref) => FavoritasRepositorio(ref.watch(baseDadosProvider)),
);

final visitasRepositorioProvider = Provider(
  (ref) => VisitasRepositorio(ref.watch(baseDadosProvider)),
);

final tempoRepositorioProvider = Provider(
  (ref) => TempoRepositorio(
    OpenMeteoApi(ref.watch(_clienteJsonProvider)),
    relogio: ref.watch(relogioProvider),
  ),
);

final avisosRepositorioProvider = Provider(
  (ref) => AvisosRepositorio(
    IpmaApi(ref.watch(_clienteJsonProvider)),
    relogio: ref.watch(relogioProvider),
  ),
);
