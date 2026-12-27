import 'package:flutter_test/flutter_test.dart';
import 'package:wavespot/dominio/geo.dart';
import 'package:wavespot/dominio/pesquisa.dart';
import 'package:wavespot/dominio/praia.dart';
import 'package:wavespot/dominio/procura_nome.dart';

import '../apoio/vetores.dart';

void main() {
  final esperado = lerVetor('pesquisa_esperado.json') as Map<String, dynamic>;

  group('lista incluída', () {
    test('tem as praias e as avaliações por confirmar esperadas', () {
      expect(
        catalogoIncluido.praias,
        hasLength(esperado['totalPraias'] as int),
      );
      expect(catalogoIncluido.porConfirmar, esperado['porConfirmar']);
    });

    test('tem as praias tranquilas esperadas', () {
      final tranquilas = [
        for (final praia in catalogoIncluido.praias)
          if (catalogoIncluido.ehTranquila(praia)) praia.id,
      ];
      expect(tranquilas, unorderedEquals(esperado['tranquilas'] as List));
    });

    test('só tem classes de água conhecidas', () {
      expect(
        catalogoIncluido.praias.map((p) => p.classe),
        isNot(contains(null)),
      );
    });
  });

  group('pesquisa', () {
    final pesquisas = esperado['pesquisas'] as Map<String, dynamic>;
    for (final MapEntry(key: nome, value: dados) in pesquisas.entries) {
      final caso = dados as Map<String, dynamic>;
      final ponto = caso['centro'] as Map<String, dynamic>;
      final centro = Coordenadas(
        (ponto['latitude'] as num).toDouble(),
        (ponto['longitude'] as num).toDouble(),
      );
      final base = CriteriosPesquisa(raioKm: caso['raioKm'] as int);

      test('$nome: totais com cada filtro', () {
        int total(CriteriosPesquisa criterios) =>
            pesquisar(catalogoIncluido, centro, criterios).length;
        expect(total(base), caso['total']);
        expect(total(base.copyWith(tipo: FiltroTipo.mar)), caso['mar']);
        expect(
          total(base.copyWith(tipo: FiltroTipo.fluvial)),
          caso['fluviais'],
        );
        expect(
          total(base.copyWith(aguaExcelente: true)),
          caso['aguaExcelente'],
        );
        expect(
          total(base.copyWith(aguaExcelente: true, aguaBoa: true)),
          caso['aguaBoaOuExcelente'],
        );
        expect(total(base.copyWith(soTranquilas: true)), caso['tranquilas']);
      });

      for (final (chave, ordem) in [
        ('primeiras5_distancia', Ordem.distancia),
        ('primeiras5_beachscore', Ordem.beachScore),
        ('primeiras5_avaliacao', Ordem.avaliacao),
      ]) {
        test('$nome: $chave', () {
          final primeiras = pesquisar(
            catalogoIncluido,
            centro,
            base,
            ordem: ordem,
          ).take(5);
          expect([
            for (final e in primeiras)
              {'id': e.praia.id, 'nome': e.praia.nome, 'km': e.distanciaKm},
          ], caso[chave]);
        });
      }
    }

    test('as praias com água não identificada ficam na lista', () {
      final encontradas = pesquisar(
        catalogoIncluido,
        const Coordenadas(39.3558, -9.3811),
        const CriteriosPesquisa(),
      );
      expect(
        encontradas.map((e) => e.praia.classe),
        contains(ClasseAgua.naoIdentificada),
      );
    });
  });

  group('procura por nome', () {
    final procuras =
        lerVetor('procura_por_nome_esperado.json') as Map<String, dynamic>;
    procuras.forEach((texto, ids) {
      test('"$texto"', () {
        final encontradas = procurarPorNome(catalogoIncluido.praias, texto);
        expect(
          encontradas.map((p) => p.id),
          unorderedEquals(ids as List<dynamic>),
        );
      });
    });

    test('não procura com uma só letra', () {
      expect(procurarPorNome(catalogoIncluido.praias, ' a '), isEmpty);
    });

    test('ignora acentos, maiúsculas e a ordem das palavras', () {
      final nomes = procurarPorNome(
        catalogoIncluido.praias,
        'porto SAO martinho',
      ).map((p) => p.nome);
      expect(nomes, contains('Praia de São Martinho do Porto'));
    });
  });

  test('praias perto: até 5, sem a própria, da mais próxima à mais longe', () {
    final falesia = catalogoIncluido.porId(2)!;
    final perto = catalogoIncluido.pertoDe(falesia);
    expect(perto, hasLength(5));
    expect(perto, isNot(contains(falesia)));
    final distancias = [
      for (final p in perto) distanciaKm(p.coordenadas, falesia.coordenadas),
    ];
    expect(distancias, [...distancias]..sort());
  });

  test('Funchal e Madrid ficam fora do continente', () {
    expect(emPortugalContinental(const Coordenadas(32.65, -16.9)), isFalse);
    expect(emPortugalContinental(const Coordenadas(40.4, -3.7)), isFalse);
    expect(emPortugalContinental(const Coordenadas(38.7, -9.1)), isTrue);
  });
}
