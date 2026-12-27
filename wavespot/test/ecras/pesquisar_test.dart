import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wavespot/dominio/geo.dart';

import '../apoio/app_de_teste.dart';

void main() {
  Future<void> localizar(AppDeTeste app) =>
      app.tocar(find.text('Localizar Praias'));

  group('procura pelo nome', () {
    testWidgets('sem internet encontra praias entre as 1258', (tester) async {
      final app = await AppDeTeste.criar(tester);
      app.semInternet = true;
      await app.abrir();
      await tester.enterText(find.byType(TextField).first, 'nazare');
      await app.assentar();
      expect(find.text('Praia da Vila Nazaré'), findsOneWidget);
      expect(find.text('Localizar Praias'), findsNothing);
      expect(app.localizacao.pedidos, 0);

      await tester.enterText(find.byType(TextField).first, 'xyz');
      await app.assentar();
      expect(find.text('Nenhuma praia com esse nome.'), findsOneWidget);

      await app.tocar(find.bySemanticsLabel('Limpar'));
      expect(find.text('Localizar Praias'), findsOneWidget);
      await app.fechar();
    });

    testWidgets('com uma letra ainda não procura', (tester) async {
      final app = await AppDeTeste.criar(tester);
      await app.abrir();
      await tester.enterText(find.byType(TextField).first, 'n');
      await app.assentar();
      expect(find.text('Localizar Praias'), findsOneWidget);
      await app.fechar();
    });
  });

  group('perto de mim', () {
    testWidgets('Peniche a 40 km tem 77 praias', (tester) async {
      final app = await AppDeTeste.criar(tester);
      await app.abrir();
      await localizar(app);
      expect(find.text('77 praias'), findsOneWidget);
      expect(find.text('Até 40 km'), findsOneWidget);
      expect(find.text('Praia da Foz do Arelho'), findsWidgets);
      expect(app.localizacao.pedidos, 1);
      await app.fechar();
    });

    testWidgets('sem GPS avisa e deixa procurar noutra localidade', (
      tester,
    ) async {
      final app = await AppDeTeste.criar(tester);
      app.localizacao.posicao = null;
      await app.abrir();
      await localizar(app);
      expect(
        find.textContaining('ou procure noutra localidade'),
        findsOneWidget,
      );
      await app.tocar(find.text('Noutra localidade'));
      await tester.enterText(find.byType(TextField).last, 'Peniche');
      await localizar(app);
      expect(find.text('77 praias'), findsOneWidget);
      expect(find.text('Praias perto de Peniche'), findsOneWidget);
      await app.fechar();
    });

    testWidgets('fora do continente explica porquê', (tester) async {
      final app = await AppDeTeste.criar(tester);
      app.localizacao.posicao = const Coordenadas(32.65, -16.9);
      await app.abrir();
      await localizar(app);
      expect(
        find.textContaining('só tem praias de Portugal continental'),
        findsOneWidget,
      );
      expect(find.text('Localizar Praias'), findsOneWidget);
      await app.fechar();
    });
  });

  group('noutra localidade', () {
    testWidgets('pede para escolher entre localidades com o mesmo nome', (
      tester,
    ) async {
      final app = await AppDeTeste.criar(tester);
      await app.abrir();
      await app.tocar(find.text('Noutra localidade'));
      await tester.enterText(find.byType(TextField).last, 'Vila Nova');
      await localizar(app);
      expect(find.text('Qual destas localidades?'), findsOneWidget);
      await app.tocar(find.text('Barcelos, Distrito de Braga'));
      expect(find.text('Praias perto de Vila Nova'), findsOneWidget);
      expect(app.localizacao.pedidos, 0);
      await app.fechar();
    });

    testWidgets('diz o que correu mal', (tester) async {
      final app = await AppDeTeste.criar(tester);
      await app.abrir();
      await app.tocar(find.text('Noutra localidade'));
      await localizar(app);
      expect(
        find.text('Escreva o nome de uma cidade, vila ou aldeia.'),
        findsOneWidget,
      );
      await tester.enterText(find.byType(TextField).last, 'Xpto');
      await localizar(app);
      expect(find.textContaining('Não encontrámos “Xpto”'), findsOneWidget);
      app.semInternet = true;
      await tester.enterText(find.byType(TextField).last, 'Peniche');
      await localizar(app);
      expect(
        find.textContaining('Não foi possível procurar a localidade'),
        findsOneWidget,
      );
      await app.fechar();
    });
  });

  group('resultados', () {
    testWidgets('os filtros respondem logo e tiram-se de uma vez', (
      tester,
    ) async {
      final app = await AppDeTeste.criar(tester);
      await app.abrir(altura: 1500);
      await localizar(app);
      await app.tocar(find.text('Filtrar'));
      await app.tocar(find.text('Boa ou melhor'));
      expect(find.text('36 praias'), findsOneWidget);
      await app.tocar(find.text('Excelente'));
      expect(find.text('35 praias'), findsOneWidget);
      await app.tocar(find.byType(Switch));
      expect(
        find.text('Até 40 km · água excelente · tranquilas'),
        findsOneWidget,
      );
      // Não há fluviais perto de Peniche: continua nos resultados.
      await app.tocar(find.text('Fluvial'));
      expect(find.text('Nenhuma praia'), findsOneWidget);
      await app.tocar(find.text('Tirar os filtros'));
      expect(find.text('77 praias'), findsOneWidget);
      await app.fechar();
    });

    testWidgets('voltar atrás mostra o formulário', (tester) async {
      final app = await AppDeTeste.criar(tester);
      await app.abrir();
      await localizar(app);
      await tester.binding.handlePopRoute();
      await app.assentar();
      expect(find.text('Localizar Praias'), findsOneWidget);
      await app.fechar();
    });

    testWidgets('sem internet ficam as praias e não há sugestões', (
      tester,
    ) async {
      final app = await AppDeTeste.criar(tester);
      app.semInternet = true;
      await app.abrir();
      await localizar(app);
      expect(find.text('77 praias'), findsOneWidget);
      expect(
        find.text('Não foi possível ver o tempo. Precisa de internet.'),
        findsOneWidget,
      );
      await app.tocar(find.text('Mapa'));
      expect(find.textContaining('fundo do mapa pode não'), findsOneWidget);
      await app.fechar();
    });

    testWidgets('deslizar um cartão muda a favorita ou abre a navegação', (
      tester,
    ) async {
      final app = await AppDeTeste.criar(tester);
      await app.abrir(altura: 1500);
      await localizar(app);
      final cartao = find.byType(Dismissible).first;
      await tester.drag(cartao, const Offset(200, 0));
      await app.assentar();
      expect(find.text('Praia adicionada aos favoritos'), findsOneWidget);
      expect(
        find.bySemanticsLabel(
          'Remover dos favoritos: Praia do Portinho da Areia Sul',
        ),
        findsOneWidget,
      );
      await tester.drag(cartao, const Offset(-200, 0));
      await app.assentar();
      expect(app.outrasApps.abertas.single.host, 'www.google.com');
      await app.fechar();
    });

    testWidgets('no mapa, tocar num grupo aproxima até às praias', (
      tester,
    ) async {
      final app = await AppDeTeste.criar(tester);
      await app.abrir();
      await localizar(app);
      await app.tocar(find.text('Mapa'));
      await tester.tap(find.bySemanticsLabel('3 praias. Toque para ver'));
      await app.assentar();
      expect(find.bySemanticsLabel('3 praias. Toque para ver'), findsNothing);
      await app.fechar();
    });
  });

  group('voltar à app', () {
    Future<void> reabrirAoFimDe(WidgetTester tester, Duration tempo) async {
      final antes = await AppDeTeste.criar(tester);
      await antes.abrir();
      await localizar(antes);
      await antes.fechar();
      final depois = await AppDeTeste.criar(tester, manterPreferencias: true);
      depois.agora = depois.agora.add(tempo);
      await depois.abrir();
      expect(depois.localizacao.pedidos, 0);
      expect(
        find.text('77 praias'),
        tempo < const Duration(minutes: 30) ? findsOneWidget : findsNothing,
      );
      await depois.fechar();
    }

    testWidgets(
      'em menos de 30 minutos repõe a pesquisa',
      (tester) => reabrirAoFimDe(tester, const Duration(minutes: 20)),
    );
    testWidgets(
      'depois disso começa no formulário',
      (tester) => reabrirAoFimDe(tester, const Duration(minutes: 40)),
    );
  });
}
