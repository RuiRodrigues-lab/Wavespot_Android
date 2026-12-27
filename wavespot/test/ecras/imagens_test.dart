import 'package:flutter_test/flutter_test.dart';
import 'package:wavespot/app.dart';
import 'package:wavespot/dados/favoritas_repositorio.dart';
import 'package:wavespot/dados/visitas_repositorio.dart';
import 'package:wavespot/dominio/guardadas.dart';
import 'package:wavespot/dominio/praia.dart';
import 'package:wavespot/l10n/lingua.dart';
import 'package:wavespot/rotas.dart';

import '../apoio/app_de_teste.dart';
import '../apoio/vetores.dart';

/// Imagens dos ecrãs com os mesmos dados das capturas do handover, para se
/// poderem comparar. Refazem-se com `flutter test --update-goldens`.
void main() {
  Praia praia(String nome) =>
      catalogoIncluido.praias.firstWhere((p) => p.nome == nome);
  String detalhe(String nome) =>
      '${Rotas.enderecoDoDetalhe(praia(nome), daPesquisa: false)}';

  Future<void> comparar(String nome) => expectLater(
    find.byType(WaveSpotApp),
    matchesGoldenFile('imagens/$nome.png'),
  );

  testWidgets('02 formulário', (tester) async {
    final app = await AppDeTeste.criar(tester);
    await app.abrir();
    await comparar('02_pesquisar');
    await app.fechar();
  });

  testWidgets('05 e 07 resultados', (tester) async {
    final app = await AppDeTeste.criar(tester);
    await app.abrir(altura: 1500);
    await app.tocar(find.text('Localizar Praias'));
    await comparar('05_resultados_lista');
    await app.tocar(find.text('Filtrar'));
    await comparar('07_resultados_filtros');
    await app.fechar();
  });

  testWidgets('08 mapa', (tester) async {
    final app = await AppDeTeste.criar(tester);
    await app.abrir();
    await app.tocar(find.text('Localizar Praias'));
    await app.tocar(find.text('Mapa'));
    await comparar('08_resultados_mapa');
    await app.fechar();
  });

  testWidgets('10 detalhe de mar', (tester) async {
    final app = await AppDeTeste.criar(
      tester,
      inicial: detalhe('Praia da Falésia'),
    );
    app.avisos = lerVetor('avisos_resposta_api_inventada.json');
    await app.abrir(altura: 3900);
    await comparar('10_detalhe_mar');
    await app.fechar();
  });

  testWidgets('19 detalhe fluvial', (tester) async {
    final fluvial = catalogoIncluido.praias.firstWhere(
      (p) => p.nome.contains('Piódão'),
    );
    final app = await AppDeTeste.criar(
      tester,
      inicial: '${Rotas.enderecoDoDetalhe(fluvial, daPesquisa: false)}',
    );
    await app.abrir(altura: 2900);
    await comparar('19_detalhe_fluvial');
    await app.fechar();
  });

  testWidgets('11, 12 e 17 favoritos e visitadas', (tester) async {
    final app = await AppDeTeste.criar(
      tester,
      inicial: '${Rotas.favoritos}?Lista=1037y4y1qyfgp7y6p1swzj6885d1vxfm1',
    );
    await app.abrir();
    await comparar('11_favoritos_lista_recebida');
    await FavoritasRepositorio(app.bd).adicionar([
      praia('Praia da Comporta'),
      praia('Praia da Falésia'),
      praia('Praia da Marinha'),
    ]);
    await VisitasRepositorio(app.bd).guardar(
      Visita.aPraia(
        praia('Praia da Falésia'),
        data: DateTime.utc(2026, 8, 12),
        nota: 'Estacionamento cheio às 11h. Água boa.',
      ),
    );
    app.router.go(Rotas.favoritos);
    await app.assentar();
    await comparar('12_favoritos');
    await app.tocar(find.text('Visitadas'));
    await comparar('17_visitadas');
    await app.fechar();
  });

  testWidgets('15 formulário da visita', (tester) async {
    final app = await AppDeTeste.criar(
      tester,
      inicial: detalhe('Praia da Falésia'),
    );
    await app.abrir();
    await app.tocar(find.text('Já visitei esta praia'));
    await comparar('15_formulario_visita');
    await app.fechar();
  });

  testWidgets('20 e 21 em inglês', (tester) async {
    final app = await AppDeTeste.criar(tester, inicial: Rotas.informacao);
    await app.preferencias.guardarLingua(Lingua.ingles);
    await app.abrir();
    await comparar('20_informacao_en');
    await app.tocar(find.text('Search'));
    await comparar('21_pesquisar_en');
    await app.fechar();
  });

  testWidgets('14 informação', (tester) async {
    final app = await AppDeTeste.criar(tester, inicial: Rotas.informacao);
    await app.abrir(altura: 1500);
    await comparar('14_informacao');
    await app.fechar();
  });
}
