import 'package:flutter_test/flutter_test.dart';
import 'package:wavespot/dados/favoritas_repositorio.dart';
import 'package:wavespot/dados/visitas_repositorio.dart';
import 'package:wavespot/dominio/guardadas.dart';
import 'package:wavespot/dominio/link_favoritas.dart';
import 'package:wavespot/dominio/praia.dart';
import 'package:wavespot/rotas.dart';

import '../apoio/app_de_teste.dart';
import '../apoio/vetores.dart';

void main() {
  Praia praia(String nome) =>
      catalogoIncluido.praias.firstWhere((p) => p.nome == nome);
  final tres = [
    praia('Praia da Marinha'),
    praia('Praia da Comporta'),
    praia('Praia da Falésia'),
  ];

  Future<AppDeTeste> comFavoritas(WidgetTester tester) async {
    final app = await AppDeTeste.criar(tester, inicial: Rotas.favoritos);
    await FavoritasRepositorio(app.bd).adicionar(tres);
    return app;
  }

  testWidgets('nunca pede o GPS sozinho, só quando a pessoa quer', (
    tester,
  ) async {
    final app = await comFavoritas(tester);
    await app.abrir();
    expect(app.localizacao.pedidos, 0);
    expect(app.localizacao.leituras, 0);
    await app.tocar(find.text('Mostrar a distância a cada praia'));
    expect(app.localizacao.pedidos, 1);
    expect(find.textContaining(' · a '), findsNWidgets(3));
    expect(find.text('Mostrar a distância a cada praia'), findsNothing);
    await app.fechar();
  });

  testWidgets('estão por ordem alfabética e partilham-se num só link', (
    tester,
  ) async {
    final app = await comFavoritas(tester);
    await app.abrir();
    final alturas = [
      for (final nome in ['Comporta', 'Falésia', 'Marinha'])
        tester.getTopLeft(find.text('Praia da $nome')).dy,
    ];
    expect(alturas, [...alturas]..sort());
    await app.tocar(find.text('Partilhar as favoritas'));
    final (texto, link) = app.partilha.feitas.single;
    expect(texto, 'As minhas 3 praias favoritas');
    final recebida = lerListaRecebida(
      link.queryParameters['Lista']!,
      catalogo: catalogoIncluido,
      favoritas: const [],
    );
    expect(
      (recebida as ListaReconhecida).praias.map((r) => r.praia),
      unorderedEquals(tres),
    );
    await app.fechar();
  });

  testWidgets('deslizar remove e "Anular" repõe', (tester) async {
    final app = await comFavoritas(tester);
    await app.abrir();
    await tester.drag(find.text('Praia da Falésia'), const Offset(250, 0));
    await app.assentar();
    expect(find.text('Praia da Falésia foi removida'), findsOneWidget);
    expect(find.text('Praia da Falésia'), findsNothing);
    await app.tocar(find.text('Anular'));
    expect(find.text('Praia da Falésia'), findsOneWidget);
    await app.fechar();
  });

  group('lista recebida', () {
    testWidgets('só entra nos favoritos se a pessoa quiser', (tester) async {
      final app = await AppDeTeste.criar(
        tester,
        inicial: '/WaveSpot/Favoritos?Lista=1037y4y1qyfgp7y6p1swzj6885d1vxfm1',
      );
      await app.abrir(altura: 1500);
      expect(find.text('Recebeu uma lista com 3 praias'), findsOneWidget);
      expect(find.textContaining('Ainda não adicionou'), findsOneWidget);
      await app.tocar(find.text('Adicionar 3 praias aos favoritos'));
      expect(find.text('3 praias adicionadas aos favoritos'), findsOneWidget);
      expect(find.text('Recebeu uma lista com 3 praias'), findsNothing);
      expect(find.text('Praia da Marinha'), findsOneWidget);
      await app.fechar();
    });

    testWidgets('incompleta mostra uma mensagem', (tester) async {
      final app = await AppDeTeste.criar(
        tester,
        inicial: '/Favoritos?Lista=1037y4y1qyfgp7y6p1',
      );
      await app.abrir();
      expect(
        find.text('Não foi possível ler a lista que recebeu'),
        findsOneWidget,
      );
      await app.tocar(find.text('Fechar'));
      expect(
        find.text('Não foi possível ler a lista que recebeu'),
        findsNothing,
      );
      await app.fechar();
    });
  });

  testWidgets('remover uma visita pede confirmação', (tester) async {
    final app = await AppDeTeste.criar(tester, inicial: Rotas.favoritos);
    await VisitasRepositorio(app.bd).guardar(
      Visita.aPraia(tres.first, data: DateTime.utc(2026, 8, 12), nota: 'Boa.'),
    );
    await app.abrir();
    await app.tocar(find.text('Visitadas'));
    final remover = find.bySemanticsLabel(
      'Remover a visita a Praia da Marinha',
    );
    await app.tocar(remover);
    await app.tocar(find.text('Cancelar'));
    expect(find.text('Boa.'), findsOneWidget);
    await app.tocar(remover);
    await app.tocar(find.text('Remover'));
    expect(find.text('Visita removida'), findsOneWidget);
    expect(find.textContaining('Ainda não marcou'), findsOneWidget);
    await app.fechar();
  });
}
