import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:wavespot/app.dart';
import 'package:wavespot/dados/base_dados.dart';
import 'package:wavespot/dados/fonte_praias.dart';
import 'package:wavespot/dados/praias_repositorio.dart';
import 'package:wavespot/dados/preferencias.dart';
import 'package:wavespot/dominio/geo.dart';
import 'package:wavespot/estado/dependencias.dart';
import 'package:wavespot/rotas.dart';
import 'package:wavespot/router.dart';
import 'package:wavespot/servicos/localizacao.dart';
import 'package:wavespot/servicos/outras_apps.dart';
import 'package:wavespot/servicos/partilha.dart';

import 'vetores.dart';

const peniche = Coordenadas(39.3558, -9.3811);

/// A app inteira, sem rede nem telefone: os serviços respondem com o que ficou
/// gravado no handover e o relógio marca a hora a que se tiraram as capturas.
class AppDeTeste {
  AppDeTeste._(this.tester, this.preferencias, this.bd, String inicial)
    : router = criarRouter(inicial: inicial);

  final WidgetTester tester;
  final Preferencias preferencias;
  final BaseDados bd;
  final GoRouter router;

  DateTime agora = DateTime.parse('2026-12-27T18:51:18Z');
  final localizacao = LocalizacaoDeTeste();
  final partilha = PartilhaDeTeste();
  final outrasApps = OutrasAppsDeTeste();

  /// Todos os endereços pedidos, para se poder ver o que saiu do telefone.
  final pedidos = <Uri>[];
  bool semInternet = false;
  Object? avisos = const <Object>[];

  /// O servidor da lista de praias. `null` enquanto não houver nenhum.
  FontePraias? servidorDePraias;

  static Future<AppDeTeste> criar(
    WidgetTester tester, {
    String inicial = Rotas.pesquisar,
    bool manterPreferencias = false,
  }) async {
    if (!manterPreferencias) {
      SharedPreferencesAsyncPlatform.instance =
          InMemorySharedPreferencesAsync.empty();
    }
    final bd = BaseDados(NativeDatabase.memory());
    return AppDeTeste._(tester, await Preferencias.abrir(), bd, inicial);
  }

  /// Mostra a app num ecrã como o das capturas: 390 de largura, a 2x.
  Future<void> abrir({
    double altura = 844,
    double letra = 1,
    double largura = 390,
  }) async {
    tester.view
      ..devicePixelRatio = 2
      ..physicalSize = Size(largura * 2, altura * 2);
    tester.platformDispatcher.textScaleFactorTestValue = letra;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(
      ProviderScope(
        retry: (_, _) => null,
        overrides: [
          preferenciasProvider.overrideWithValue(preferencias),
          baseDadosProvider.overrideWithValue(bd),
          relogioProvider.overrideWithValue(() => agora),
          clienteHttpProvider.overrideWithValue(MockClient(_responder)),
          praiasRepositorioProvider.overrideWithValue(
            PraiasRepositorio(
              bd,
              incluida: FonteIncluida(_FicheirosDaApp()),
              remota: () => servidorDePraias,
              relogio: () => agora,
            ),
          ),
          localizacaoProvider.overrideWithValue(localizacao),
          partilhaProvider.overrideWithValue(partilha),
          outrasAppsProvider.overrideWithValue(outrasApps),
          semRedeProvider.overrideWith((_) => Stream.value(semInternet)),
          mosaicosProvider.overrideWithValue(_SemMosaicos.new),
          routerProvider.overrideWithValue(router),
        ],
        child: const WaveSpotApp(),
      ),
    );
    await assentar();
  }

  /// Deixa acabar o que está a decorrer e carrega as imagens.
  Future<void> assentar() async {
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    await tester.runAsync(() async {
      for (final elemento in find.byType(Image).evaluate().toList()) {
        await precacheImage((elemento.widget as Image).image, elemento);
      }
    });
    await tester.pump(const Duration(milliseconds: 400));
  }

  Future<void> tocar(Finder onde) async {
    if (onde.hitTestable().evaluate().isEmpty) {
      await tester.ensureVisible(onde);
      await tester.pump();
    }
    await tester.tap(onde);
    await assentar();
  }

  /// Desmonta a app e deixa correr os temporizadores que ela ainda tinha.
  Future<void> fechar() async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
    router.dispose();
    await bd.close();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<http.Response> _responder(http.Request pedido) async {
    pedidos.add(pedido.url);
    if (semInternet) throw http.ClientException('sem rede', pedido.url);
    return switch (pedido.url.host) {
      'api.open-meteo.com' => _json(_tempo(pedido.url)),
      'marine-api.open-meteo.com' => _json(_gravado['falesia_mar']),
      'geocoding-api.open-meteo.com' => _json(_localidades(pedido.url)),
      'api.ipma.pt' => _json(avisos),
      _ => http.Response('', 404),
    };
  }

  static final _gravado =
      lerVetor('tempo_respostas_api.json') as Map<String, dynamic>;
  static final _sugestoes = lerCasos('sugestoes_esperado.json');

  static Object? _tempo(Uri endereco) {
    final latitudes = endereco.queryParameters['latitude']!.split(',');
    if (latitudes.length == 1 && endereco.query.contains('hourly')) {
      return _gravado[latitudes.single.startsWith('40')
          ? 'piodao_tempo'
          : 'falesia_tempo'];
    }
    final paraHoje = endereco.query.contains('current');
    final caso = _sugestoes.firstWhere(
      (caso) => caso['resposta'] != null && (caso['dia'] == 'hoje') == paraHoje,
    );
    final lugares = caso['resposta'] as List;
    return [
      for (var i = 0; i < latitudes.length; i++) lugares[i % lugares.length],
    ];
  }

  static Object? _localidades(Uri endereco) {
    Map<String, Object> lugar(
      String nome,
      double latitude,
      double longitude,
      String concelho,
      String distrito,
    ) => {
      'name': nome,
      'latitude': latitude,
      'longitude': longitude,
      'feature_code': 'PPL',
      'admin1': distrito,
      'admin2': concelho,
    };
    return switch (endereco.queryParameters['name']) {
      'Peniche' => {
        'results': [
          lugar('Peniche', 39.3558, -9.3811, 'Peniche', 'Distrito de Leiria'),
        ],
      },
      'Vila Nova' => {
        'results': [
          lugar(
            'Vila Nova',
            40.1,
            -8.3,
            'Miranda do Corvo',
            'Distrito de '
                'Coimbra',
          ),
          lugar('Vila Nova', 41.5, -8.6, 'Barcelos', 'Distrito de Braga'),
        ],
      },
      _ => <String, Object>{},
    };
  }
}

http.Response _json(Object? dados) => http.Response.bytes(
  utf8.encode(jsonEncode(dados)),
  200,
  headers: {'content-type': 'application/json'},
);

class LocalizacaoDeTeste implements Localizacao {
  Coordenadas? posicao = peniche;
  int pedidos = 0;
  int leituras = 0;

  @override
  Future<Coordenadas?> pedir() async {
    pedidos++;
    return posicao;
  }

  @override
  Future<Coordenadas?> lerSePermitido() async {
    leituras++;
    return posicao;
  }
}

class PartilhaDeTeste implements Partilha {
  final feitas = <(String, Uri)>[];
  ResultadoDaPartilha resultado = ResultadoDaPartilha.aberta;

  @override
  Future<ResultadoDaPartilha> partilhar(
    String texto,
    Uri link, {
    Rect? origem,
  }) async {
    feitas.add((texto, link));
    return resultado;
  }
}

class OutrasAppsDeTeste implements OutrasApps {
  final abertas = <Uri>[];
  bool ha = true;

  @override
  Future<bool> abrir(Uri endereco) async {
    abertas.add(endereco);
    return ha;
  }
}

/// Lê os ficheiros da app diretamente do disco.
class _FicheirosDaApp extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) async =>
      ByteData.sublistView(File(key).readAsBytesSync());
}

/// Mosaicos transparentes, para os testes não usarem a internet.
class _SemMosaicos extends TileProvider {
  static final _pixel = MemoryImage(
    base64Decode(
      'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAAC0lEQVR42mNgAAIAAAUA'
      'AXpeqz8AAAAASUVORK5CYII=',
    ),
  );

  @override
  ImageProvider getImage(TileCoordinates coordinates, TileLayer options) =>
      _pixel;
}
