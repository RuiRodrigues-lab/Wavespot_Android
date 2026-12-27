import 'package:flutter_test/flutter_test.dart';
import 'package:wavespot/dominio/geo.dart';

import '../apoio/app_de_teste.dart';
import '../apoio/vetores.dart';

/// A posição da pessoa nunca sai do telefone: aos serviços só podem chegar
/// coordenadas de praias da lista e o nome da localidade escrita.
void main() {
  testWidgets('nenhum pedido leva a posição da pessoa', (tester) async {
    const pessoa = Coordenadas(39.35581, -9.38117);
    final app = await AppDeTeste.criar(tester);
    app.localizacao.posicao = pessoa;
    await app.abrir(altura: 1500);

    await app.tocar(find.text('Localizar Praias'));
    await app.tocar(find.text('Amanhã'));
    await app.tocar(find.text('Mapa'));
    await app.tocar(find.text('Lista'));
    await app.tocar(find.text('Praia da Foz do Arelho').first);
    await app.tocar(find.bySemanticsLabel('Adicionar aos favoritos'));
    await app.tocar(find.text('Navegar até à praia'));
    await app.tocar(find.text('Partilhar'));
    await app.tocar(find.text('Favoritos'));
    await app.tocar(find.text('Partilhar as favoritas'));

    final daLista = {
      for (final praia in catalogoIncluido.praias)
        for (final casas in [4, 5, 6])
          (
            praia.coordenadas.latitude.toStringAsFixed(casas),
            praia.coordenadas.longitude.toStringAsFixed(casas),
          ),
    };
    var lidas = 0;
    for (final pedido in app.pedidos) {
      final latitudes = pedido.queryParameters['latitude']?.split(',') ?? [];
      final longitudes = pedido.queryParameters['longitude']?.split(',') ?? [];
      expect(longitudes, hasLength(latitudes.length));
      for (final (i, latitude) in latitudes.indexed) {
        final casas = latitude.split('.').last.length;
        final longitude = double.parse(longitudes[i]).toStringAsFixed(casas);
        expect(daLista, contains((latitude, longitude)), reason: '$pedido');
        lidas++;
      }
    }
    expect(lidas, greaterThan(20), reason: 'o teste tem de ver pedidos');

    final saidas = [
      ...app.pedidos,
      ...app.outrasApps.abertas,
      for (final (_, link) in app.partilha.feitas) link,
    ];
    expect(app.partilha.feitas, hasLength(2));
    for (final endereco in saidas) {
      expect('$endereco', isNot(contains('39.3558')));
      expect('$endereco', isNot(contains('9.3811')));
    }
    await app.fechar();
  });
}
