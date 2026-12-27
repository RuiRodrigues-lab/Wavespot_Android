import 'package:flutter_test/flutter_test.dart';
import 'package:wavespot/dominio/guardadas.dart';
import 'package:wavespot/dominio/link_favoritas.dart';
import 'package:wavespot/dominio/link_praia.dart';

import '../apoio/vetores.dart';

void main() {
  final base = Uri.parse('https://exemplo.pt/WaveSpot');

  group('lista de favoritas', () {
    for (final caso in lerCasos('link_favoritas_esperado.json')) {
      test(caso['caso'] as String, () {
        final esperado = caso['esperado'] as Map<String, dynamic>;
        final lida = lerListaRecebida(
          caso['Lista'] as String,
          catalogo: catalogoIncluido,
          favoritas: const [],
        );
        if (esperado['Estado'] == 3) {
          expect(lida, isA<ListaInvalida>());
          return;
        }
        final lista = lida as ListaReconhecida;
        expect(lista.praias.map((p) => p.praia.nome), esperado['reconhecidas']);
        expect(lista.novas, hasLength(esperado['Novas'] as int));
        expect(lista.desconhecidas, esperado['Desconhecidas']);
      });
    }

    test('o exemplo do handover é o que a app escreve', () {
      final favoritas = [
        for (final nome in [
          'Praia da Falésia',
          'Praia da Marinha',
          'Praia da Comporta',
        ])
          Favorita.dePraia(
            catalogoIncluido.praias.firstWhere((p) => p.nome == nome),
          ),
      ];
      expect(
        codificarFavoritas(favoritas),
        '1037y4y1qyfgp7y6p1swzj6885d1vxfm1',
      );
    });

    test('ida e volta com 200 praias, e assinala as que já são favoritas', () {
      final favoritas = [
        for (final praia in catalogoIncluido.praias.take(250))
          Favorita.dePraia(praia),
      ];
      final endereco = enderecoDasFavoritas(base, favoritas);
      expect(endereco.path, '/WaveSpot/Favoritos');
      final lista = lerListaRecebida(
        endereco.queryParameters['Lista']!,
        catalogo: catalogoIncluido,
        favoritas: favoritas.take(10).toList(),
      ) as ListaReconhecida;
      expect(lista.praias, hasLength(maximoDePraiasNoLink));
      expect(lista.praias.where((p) => p.jaFavorita), hasLength(10));
      expect(lista.desconhecidas, 0);
    });
  });

  group('uma praia', () {
    test('todas as praias voltam a ser encontradas pelo seu link', () {
      for (final praia in catalogoIncluido.praias) {
        final endereco = LinkPraia.dePraia(praia).endereco(base);
        final lido = LinkPraia.ler(
          Uri.parse(endereco.toString()).queryParameters,
        );
        expect(lido?.praiaEm(catalogoIncluido), praia);
      }
    });

    test('sem coordenadas válidas bastam o nome e o código', () {
      final falesia = catalogoIncluido.porId(2)!;
      for (final (lat, lon) in [
        (null, null),
        ('abc', '-8'),
        ('0', '0'),
        ('NaN', 'Infinity'),
        ('91', '-8'),
      ]) {
        final link = LinkPraia.ler({
          'Nome': falesia.nome,
          'Codigo': falesia.placeId,
          'Lat': ?lat,
          'Lon': ?lon,
        });
        expect(link!.coordenadas, isNull);
        expect(link.praiaEm(catalogoIncluido), falesia);
      }
    });

    test('coordenadas longe da praia não a encontram', () {
      final falesia = catalogoIncluido.porId(2)!;
      final link = LinkPraia.ler({
        'Nome': falesia.nome,
        'Codigo': falesia.placeId,
        'Lat': '41.1',
        'Lon': '-8.6',
      });
      expect(link!.praiaEm(catalogoIncluido), isNull);
    });

    test('recusa nomes vazios ou enormes', () {
      expect(LinkPraia.ler({'Codigo': 'x'}), isNull);
      expect(LinkPraia.ler({'Nome': 'a' * 101, 'Codigo': 'x'}), isNull);
      expect(LinkPraia.ler({'Nome': 'Praia', 'Codigo': 'x' * 301}), isNull);
    });

    test('repõe as letras estragadas dos links antigos', () {
      expect(corrigirNome('Praia da \u00c3\u0081gua'), 'Praia da Água');
      expect(corrigirNome('\u00c3\u008dlhavo'), 'Ílhavo');
      expect(corrigirNome('Praia de S\u00e3o Jo\u00e3o'), 'Praia de São João');
    });
  });
}
