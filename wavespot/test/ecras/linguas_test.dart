import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wavespot/dados/favoritas_repositorio.dart';
import 'package:wavespot/l10n/lingua.dart';
import 'package:wavespot/rotas.dart';

import '../apoio/app_de_teste.dart';
import '../apoio/vetores.dart';

/// Todos os ecrãs nas três línguas, num telefone estreito e com letra ao dobro.
/// Um texto que não caiba faz falhar o teste.
void main() {
  final falesia = catalogoIncluido.praias.firstWhere(
    (p) => p.nome == 'Praia da Falésia',
  );
  final ecras = {
    'formulário': Rotas.pesquisar,
    'favoritos': '${Rotas.favoritos}?Lista=1037y4y1qyfgp7y6p1swzj6885d1vxfm1',
    'informação': Rotas.informacao,
    'detalhe': '${Rotas.enderecoDoDetalhe(falesia, daPesquisa: false)}',
  };

  for (final lingua in Lingua.values) {
    for (final MapEntry(key: nome, value: endereco) in ecras.entries) {
      testWidgets('$nome em ${lingua.nome} com letra grande', (tester) async {
        final app = await AppDeTeste.criar(tester, inicial: endereco);
        await app.preferencias.guardarLingua(lingua);
        await FavoritasRepositorio(app.bd).adicionar([falesia]);
        app.avisos = lerVetor('avisos_resposta_api_inventada.json');
        await app.abrir(largura: 320, altura: 9000, letra: 2);
        expect(tester.takeException(), isNull);
        await app.fechar();
      });
    }

    testWidgets('resultados em ${lingua.nome} com letra grande', (
      tester,
    ) async {
      final app = await AppDeTeste.criar(tester);
      await app.preferencias.guardarLingua(lingua);
      await app.abrir(largura: 320, altura: 5000, letra: 2);
      await app.tocar(find.byType(FilledButton));
      await app.tocar(find.byType(OutlinedButton).last);
      expect(tester.takeException(), isNull);
      await app.fechar();
    });
  }

  testWidgets('com o telefone em modo escuro a app continua clara', (
    tester,
  ) async {
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
    final app = await AppDeTeste.criar(tester);
    await app.abrir();
    final tema = Theme.of(tester.element(find.byType(TextField).first));
    expect(tema.brightness, Brightness.light);
    await app.fechar();
  });

  testWidgets('as zonas de toque têm pelo menos 48 px e nome', (tester) async {
    final semantica = tester.ensureSemantics();
    for (final endereco in ecras.values) {
      final app = await AppDeTeste.criar(tester, inicial: endereco);
      await FavoritasRepositorio(app.bd).adicionar([falesia]);
      await app.abrir();
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      await app.fechar();
    }
    semantica.dispose();
  });
}
