import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wavespot/dominio/praia.dart';
import 'package:wavespot/ecras/detalhe/detalhe_ecra.dart';
import 'package:wavespot/rotas.dart';

import '../apoio/app_de_teste.dart';
import '../apoio/vetores.dart';

Praia _praia(bool Function(Praia) qual) =>
    catalogoIncluido.praias.firstWhere(qual);

String _endereco(Praia praia) =>
    '${Rotas.enderecoDoDetalhe(praia, daPesquisa: false)}';

void main() {
  final falesia = _praia((p) => p.nome == 'Praia da Falésia');

  group('links', () {
    for (final (nome, link) in [
      ('sem nada', '/DetalhePraia'),
      ('com um nome enorme', '/DetalhePraia?Nome=${'A' * 101}&Lat=x'),
      ('com um caminho que não existe', '/Outra/coisa?Nome=%3Cb%3EOlá'),
    ]) {
      testWidgets('$nome mostra uma mensagem', (tester) async {
        final app = await AppDeTeste.criar(tester, inicial: link);
        await app.abrir();
        expect(find.byType(DetalheEcra), findsOneWidget);
        expect(find.textContaining('link'), findsOneWidget);
        expect(find.textContaining('Olá'), findsNothing);
        await app.tocar(find.bySemanticsLabel('Ir para a pesquisa'));
        expect(find.text('Localizar Praias'), findsOneWidget);
        await app.fechar();
      });
    }

    testWidgets('de uma praia que não existe não mostra o nome recebido', (
      tester,
    ) async {
      final app = await AppDeTeste.criar(
        tester,
        inicial: '/DetalhePraia?Nome=Ligue%20ja&Lat=x&Lon=NaN',
      );
      await app.abrir();
      expect(find.textContaining('Ligue ja'), findsNothing);
      expect(find.textContaining('já não está na lista'), findsOneWidget);
      await app.fechar();
    });

    testWidgets('antigos, com a pasta WaveSpot, também abrem', (tester) async {
      final app = await AppDeTeste.criar(
        tester,
        inicial: '/WaveSpot${_endereco(falesia)}',
      );
      await app.abrir();
      expect(find.text('Praia da Falésia'), findsOneWidget);
      await app.fechar();
    });
  });

  testWidgets('sem internet mostra a praia e deixa tentar outra vez', (
    tester,
  ) async {
    final app = await AppDeTeste.criar(tester, inicial: _endereco(falesia));
    app.semInternet = true;
    await app.abrir(altura: 2000);
    expect(find.text('9,84'), findsOneWidget);
    expect(
      find.text('Não foi possível ler o tempo. Precisa de internet.'),
      findsOneWidget,
    );
    app.semInternet = false;
    await app.tocar(find.text('Tentar de novo'));
    expect(find.text('15 °C, céu limpo'), findsOneWidget);
    await app.fechar();
  });

  testWidgets('uma avaliação por confirmar não é mostrada como certa', (
    tester,
  ) async {
    final praia = _praia((p) => p.porConfirmar);
    final app = await AppDeTeste.criar(tester, inicial: _endereco(praia));
    await app.abrir(altura: 2000);
    expect(find.text('–'), findsNWidgets(3));
    expect(find.textContaining('Avaliação por confirmar'), findsWidgets);
    await app.fechar();
  });

  testWidgets('guarda, muda e remove a visita', (tester) async {
    final app = await AppDeTeste.criar(tester, inicial: _endereco(falesia));
    await app.abrir(altura: 4200);
    await app.tocar(find.text('Já visitei esta praia'));
    expect(find.text('27/12/2026'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'Água fria.');
    await app.tocar(find.text('Guardar'));
    expect(find.text('Visitada em 27/12/2026'), findsOneWidget);
    expect(find.text('Água fria.'), findsOneWidget);
    expect(find.text('Já visitada'), findsOneWidget);

    await app.tocar(find.text('Editar'));
    await app.tocar(find.text('Remover visita'));
    await app.tocar(find.text('Remover'));
    expect(find.text('Já visitei esta praia'), findsOneWidget);
    await app.fechar();
  });

  testWidgets('partilha com um link que a app volta a abrir', (tester) async {
    final app = await AppDeTeste.criar(tester, inicial: _endereco(falesia));
    await app.abrir();
    await app.tocar(find.text('Partilhar'));
    final (texto, link) = app.partilha.feitas.single;
    expect(texto, 'Vê esta praia: Praia da Falésia');
    await app.fechar();

    final outra = await AppDeTeste.criar(
      tester,
      inicial: '${link.path}?${link.query}',
    );
    await outra.abrir();
    expect(find.text('Praia da Falésia'), findsOneWidget);
    await outra.fechar();
  });

  testWidgets('os avisos do IPMA aparecem do mais grave para o menos', (
    tester,
  ) async {
    final app = await AppDeTeste.criar(tester, inicial: _endereco(falesia));
    app.avisos = lerVetor('avisos_resposta_api_inventada.json');
    await app.abrir(altura: 2000);
    final alturas = [
      for (final titulo in [
        'Aviso vermelho: trovoada',
        'Aviso laranja: agitação marítima',
        'Aviso amarelo: vento',
      ])
        tester.getTopLeft(find.text(titulo)).dy,
    ];
    expect(alturas, [...alturas]..sort());
    expect(find.text('Fonte: IPMA, distrito de Faro'), findsOneWidget);
    await app.fechar();
  });

  testWidgets('abre uma praia perto e volta à anterior', (tester) async {
    final app = await AppDeTeste.criar(tester, inicial: _endereco(falesia));
    await app.abrir(altura: 4200);
    await app.tocar(find.text('Praia dos Tomates'));
    expect(find.text('Praia dos Tomates'), findsOneWidget);
    await app.tocar(find.bySemanticsLabel('Voltar'));
    expect(find.text('Praia da Falésia'), findsOneWidget);
    await app.fechar();
  });
}
