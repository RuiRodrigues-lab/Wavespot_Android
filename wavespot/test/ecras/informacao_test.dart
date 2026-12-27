import 'package:flutter_test/flutter_test.dart';
import 'package:wavespot/dados/cliente_json.dart';
import 'package:wavespot/dados/favoritas_repositorio.dart';
import 'package:wavespot/dados/fonte_praias.dart';
import 'package:wavespot/rotas.dart';

import '../apoio/app_de_teste.dart';
import '../apoio/vetores.dart';

class _Servidor implements FontePraias {
  _Servidor(this.resposta);

  final ListaDePraias Function() resposta;

  @override
  Future<ListaDePraias?> ler({String? versaoAtual}) async => resposta();
}

void main() {
  Future<AppDeTeste> abrir(WidgetTester tester) async {
    final app = await AppDeTeste.criar(tester, inicial: Rotas.informacao);
    await FavoritasRepositorio(app.bd)
        .adicionar([catalogoIncluido.praias.first]);
    await app.abrir(altura: 1500);
    return app;
  }

  testWidgets('a língua muda logo em toda a app', (tester) async {
    final app = await abrir(tester);
    await app.tocar(find.text('English'));
    expect(find.text('On this phone'), findsOneWidget);
    await app.tocar(find.text('Español'));
    expect(find.text('En este teléfono'), findsOneWidget);
    expect(app.preferencias.lingua.codigo, 'es-ES');
    await app.fechar();
  });

  testWidgets('uma atualização falhada não altera nada', (tester) async {
    final app = await abrir(tester);
    app.servidorDePraias = _Servidor(
      () => throw const FalhaDoServico('em baixo'),
    );
    await app.tocar(find.text('Atualizar praias'));
    expect(
      find.textContaining('Os dados guardados foram mantidos'),
      findsOneWidget,
    );
    expect(find.text('1258'), findsOneWidget);
    expect(find.text('ainda não'), findsOneWidget);
    await app.fechar();
  });

  testWidgets('o Reset volta à lista da app e mantém as favoritas', (
    tester,
  ) async {
    final app = await abrir(tester);
    await app.preferencias.guardarPosicao(peniche);
    app.servidorDePraias = _Servidor(
      () => (praias: catalogoIncluido.praias.take(900).toList(), versao: '"2"'),
    );
    await app.tocar(find.text('Atualizar praias'));
    expect(find.text('Praias atualizadas'), findsOneWidget);
    expect(find.text('900'), findsOneWidget);

    app.semInternet = true;
    await app.tocar(find.text('Reset'));
    await app.tocar(find.text('Cancelar'));
    expect(find.text('900'), findsOneWidget);
    await app.tocar(find.text('Reset'));
    await app.tocar(find.text('Reset').last);
    expect(find.text('1258'), findsOneWidget);
    expect(find.text('1'), findsOneWidget, reason: 'a favorita continua lá');
    expect(app.preferencias.ultimaPosicao, isNull);
    await app.fechar();
  });
}
