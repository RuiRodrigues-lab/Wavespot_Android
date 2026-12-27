import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:wavespot/dados/base_dados.dart';
import 'package:wavespot/dados/cliente_json.dart';
import 'package:wavespot/dados/favoritas_repositorio.dart';
import 'package:wavespot/dados/fonte_praias.dart';
import 'package:wavespot/dados/leitor_praias.dart';
import 'package:wavespot/dados/praias_repositorio.dart';
import 'package:wavespot/dados/visitas_repositorio.dart';
import 'package:wavespot/dominio/guardadas.dart';

import '../apoio/vetores.dart';

Map<String, Object?> linha(
  int id, {
  String nome = 'Praia A',
  double rating = 4.5,
  double latitude = 37.1,
}) => {
  'id': id,
  'nome': nome,
  'latitude': latitude,
  'longitude': -8.1,
  'fluvial': 0,
  'oceano': 1,
  'classeDeQualidade': 'Excelente',
  'rating': rating,
  'userRatingsTotal': 100,
  'placeId': 'x$id',
  'beachScore': 7.5,
  'porConfirmar': false,
};

/// Uma lista incluída que se pode trocar, como numa versão nova da app.
class FicheirosFalsos extends CachingAssetBundle {
  FicheirosFalsos(this.praias);

  List<Map<String, Object?>> praias;

  @override
  Future<ByteData> load(String key) async =>
      ByteData.sublistView(utf8.encode(jsonEncode(praias)));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late BaseDados bd;
  late DateTime agora;
  late List<http.Request> pedidos;
  late http.Response Function() resposta;

  setUp(() {
    bd = BaseDados(NativeDatabase.memory());
    agora = DateTime(2026, 7, 1, 10);
    pedidos = [];
    resposta = () => http.Response('', 304);
  });
  tearDown(() => bd.close());

  PraiasRepositorio repositorio({
    AssetBundle? ficheiros,
    bool comRemota = true,
  }) => PraiasRepositorio(
    bd,
    incluida: FonteIncluida(ficheiros ?? FicheirosFalsos([linha(1)])),
    remota: () => comRemota
        ? FonteHttp(
            ClienteJson(
              MockClient((pedido) async {
                pedidos.add(pedido);
                return resposta();
              }),
            ),
            Uri.parse('https://exemplo.pt/praias.json'),
          )
        : null,
    relogio: () => agora,
  );

  http.Response listaRemota(List<Object?> praias, {String etag = '"v2"'}) =>
      http.Response.bytes(
        utf8.encode(jsonEncode(praias)),
        200,
        headers: {'etag': etag},
      );

  group('lista de praias', () {
    test('a primeira abertura mostra as 1258 sem nenhum pedido', () async {
      final praias = repositorio(ficheiros: rootBundle);
      final catalogo = await praias.carregar();
      expect(catalogo.praias, hasLength(1258));
      expect((await praias.carregar()).temAsMesmasPraias(catalogo), isTrue);
      expect(catalogo.temAsMesmasPraias(catalogoIncluido), isTrue);
      expect(pedidos, isEmpty);
    });

    test('uma versão nova da app traz a sua lista', () async {
      final ficheiros = FicheirosFalsos([linha(1)]);
      await repositorio(ficheiros: ficheiros).carregar();
      ficheiros.praias = [linha(5), linha(6, nome: 'Praia B')];
      final novas = await repositorio(ficheiros: ficheiros).carregar();
      expect(novas.praias.map((p) => p.id), [5, 6]);
    });

    test('troca a lista e só volta a verificar uma hora depois', () async {
      final praias = repositorio();
      await praias.carregar();
      resposta = () => listaRemota([linha(9)]);
      expect(await praias.atualizar(), ResultadoDaAtualizacao.atualizadas);
      expect((await praias.carregar()).praias.single.id, 9);
      expect(pedidos.single.headers, isNot(contains('If-None-Match')));

      agora = agora.add(const Duration(minutes: 59));
      expect(await praias.atualizar(), ResultadoDaAtualizacao.dispensada);
      expect(pedidos, hasLength(1));

      resposta = () => http.Response('', 304);
      expect(
        await praias.atualizar(forcar: true),
        ResultadoDaAtualizacao.emDia,
      );
      expect(pedidos.last.headers['If-None-Match'], '"v2"');
    });

    test('uma atualização falhada não altera nada', () async {
      final praias = repositorio();
      final antes = await praias.carregar();
      final falhas = <http.Response Function()>[
        () => throw http.ClientException('sem rede'),
        () => http.Response('', 500),
        () => http.Response('<html></html>', 200),
        () => listaRemota([]),
        () => listaRemota([linha(1), linha(1)]),
        () => listaRemota([linha(1), linha(2, nome: ' ')]),
        () => listaRemota([linha(1), linha(2, latitude: 0)]),
        () => http.Response.bytes([0xff, 0xfe, 0x00], 200),
      ];
      for (final falha in falhas) {
        resposta = falha;
        expect(
          await praias.atualizar(forcar: true),
          ResultadoDaAtualizacao.falhou,
        );
        expect((await praias.carregar()).temAsMesmasPraias(antes), isTrue);
        expect(await praias.observarVerificacao().first, isNull);
      }
    });

    test('dois pedidos ao mesmo tempo correm um de cada vez', () async {
      final praias = repositorio();
      await praias.carregar();
      resposta = () => listaRemota([linha(9)]);
      final resultados = await Future.wait([
        praias.atualizar(),
        praias.atualizar(),
      ]);
      expect(resultados, [
        ResultadoDaAtualizacao.atualizadas,
        ResultadoDaAtualizacao.dispensada,
      ]);
      expect(pedidos, hasLength(1));
    });

    test('sem endereço configurado compara com a lista incluída', () async {
      final praias = repositorio(comRemota: false);
      await praias.carregar();
      expect(
        await praias.atualizar(forcar: true),
        ResultadoDaAtualizacao.emDia,
      );
      expect(await praias.observarVerificacao().first, agora);
    });
  });

  test('favoritas e visitas sobrevivem à atualização e ao reset', () async {
    final praias = repositorio(
      ficheiros: FicheirosFalsos([linha(1), linha(2, nome: 'Praia B')]),
    );
    final catalogo = await praias.carregar();
    final favoritas = FavoritasRepositorio(bd);
    final visitas = VisitasRepositorio(bd);
    await favoritas.adicionar(catalogo.praias);
    await visitas.guardar(
      Visita.aPraia(
        catalogo.praias.first,
        data: DateTime.utc(2026, 6, 30),
        nota: 'Água fria',
      ),
    );

    // A praia A volta com outro Id e outra avaliação; a B desaparece.
    resposta = () => listaRemota([linha(77, rating: 4.9)]);
    await praias.atualizar(forcar: true);
    final [a, b] = await favoritas.observar().first;
    expect((a.nome, a.rating), ('Praia A', 4.9));
    expect((b.nome, b.rating), ('Praia B', 4.5));
    expect(a.praiaEm(await praias.carregar())?.id, 77);
    expect(b.praiaEm(await praias.carregar()), isNull);

    await praias.repor();
    expect((await praias.carregar()).praias, hasLength(2));
    expect(await favoritas.observar().first, hasLength(2));
    final visita = (await visitas.observar().first).single;
    expect(visita.data, DateTime.utc(2026, 6, 30));
    expect(visita.nota, 'Água fria');
  });

  group('favoritas', () {
    test('alternar, remover e anular não criam repetidas', () async {
      final favoritas = FavoritasRepositorio(bd);
      final falesia = catalogoIncluido.porId(2)!;
      expect(await favoritas.alternar(falesia), isTrue);
      expect(await favoritas.adicionar([falesia, falesia]), 0);
      final guardada = (await favoritas.observar().first).single;
      await favoritas.remover(guardada);
      expect(await favoritas.observar().first, isEmpty);
      await favoritas.repor(guardada);
      await favoritas.repor(guardada);
      expect(await favoritas.observar().first, hasLength(1));
      expect(await favoritas.alternar(falesia), isFalse);
      expect(await favoritas.observar().first, isEmpty);
    });

    test('ficam por ordem alfabética, sem olhar a acentos', () async {
      final favoritas = FavoritasRepositorio(bd);
      final praias = lerListaDePraias(
        jsonEncode([
          linha(1, nome: 'Zambujeira'),
          linha(2, nome: 'Água Doce'),
          linha(3, nome: 'Barra'),
        ]),
      );
      await favoritas.adicionar(praias);
      expect((await favoritas.observar().first).map((f) => f.nome), [
        'Água Doce',
        'Barra',
        'Zambujeira',
      ]);
    });
  });

  test('uma visita muda sem se duplicar, e a mais recente vem antes', () async {
    final visitas = VisitasRepositorio(bd);
    final praia = catalogoIncluido.porId(2)!;
    await visitas.guardar(Visita.aPraia(praia, data: DateTime.utc(2026, 1, 5)));
    await visitas.guardar(
      Visita.aPraia(catalogoIncluido.porId(3)!, data: DateTime.utc(2026, 5, 5)),
    );
    final antiga = (await visitas.observar().first).last;
    expect(antiga.ehA(praia), isTrue);
    await visitas.guardar(
      Visita.aPraia(praia, id: antiga.id, data: DateTime.utc(2026, 6, 1)),
    );
    final depois = await visitas.observar().first;
    expect(depois.map((v) => v.data), [
      DateTime.utc(2026, 6, 1),
      DateTime.utc(2026, 5, 5),
    ]);
    await visitas.remover(depois.first);
    expect(await visitas.observar().first, hasLength(1));
  });
}
