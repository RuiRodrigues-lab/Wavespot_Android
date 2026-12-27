import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:wavespot/dominio/agrupamento.dart';
import 'package:wavespot/dominio/avisos_ipma.dart';
import 'package:wavespot/dominio/dias.dart';
import 'package:wavespot/dominio/geo.dart';
import 'package:wavespot/dominio/guardadas.dart';
import 'package:wavespot/dominio/localidades.dart';
import 'package:wavespot/dominio/melhor_hora.dart';
import 'package:wavespot/dominio/numeros.dart';
import 'package:wavespot/dominio/pesquisa.dart';
import 'package:wavespot/dominio/previsao.dart';
import 'package:wavespot/dominio/regresso.dart';
import 'package:wavespot/textos/comuns.dart';

import '../apoio/vetores.dart';

void main() {
  group('arredondar como o JavaScript', () {
    test('metades negativas sobem', () {
      expect(arredondar(-2.5), -2);
      expect(arredondar(2.5), 3);
    });

    test('nunca escreve menos zero', () {
      expect(textosEm('pt-PT').numero(-0.4), '0');
      expect(textosEm('pt-PT').numero(-0.04, 1), '0,0');
      expect(textosEm('en-GB').numero(1.25, 1), '1.3');
    });
  });

  test('cada praia fica no distrito certo', () {
    final esperado =
        lerVetor('avisos_distrito_por_praia.json') as Map<String, dynamic>;
    final textos = textosEm('pt-PT');
    esperado.forEach((zona, ids) {
      for (final id in ids as List<dynamic>) {
        final praia = catalogoIncluido.porId(id as int)!;
        final distrito = distritoDe(praia.coordenadas)!;
        expect(textos.distrito(distrito.name), zona, reason: '$praia');
      }
    });
    expect(
      esperado.values.expand((ids) => ids as List<dynamic>),
      hasLength(catalogoIncluido.praias.length),
    );
  });

  group('dias', () {
    test('contam-se pelo calendário na mudança da hora', () {
      // Em Portugal, 25 de outubro de 2026 tem 25 horas.
      expect(diasEntre(DateTime(2026, 10, 25), DateTime(2026, 10, 26)), 1);
      expect(
        diasEntre(DateTime(2026, 3, 28, 23, 59), DateTime(2026, 3, 29)),
        1,
      );
    });

    test('regressar à app só pede de novo após 30 minutos ou noutro dia', () {
      final vigia = VigiaDoRegresso(DateTime(2026, 7, 1, 23, 40));
      expect(vigia.ver(DateTime(2026, 7, 1, 23, 59)), isNull);
      expect(vigia.ver(DateTime(2026, 7, 2, 0, 1)), 1);
      expect(vigia.ver(DateTime(2026, 7, 2, 0, 20)), isNull);
      expect(vigia.ver(DateTime(2026, 7, 2, 0, 31)), 0);
    });
  });

  group('melhor hora', () {
    HoraPrevista hora(
      int h, {
      double temperatura = 24,
      double vento = 5,
      double chuva = 0,
      double uv = 3,
      int codigo = 0,
    }) => HoraPrevista(
      quando: DateTime.utc(2026, 7, 1, h),
      comSol: true,
      temperatura: temperatura,
      vento: vento,
      chuva: chuva,
      uv: uv,
      codigo: codigo,
    );
    final dia = DateTime.utc(2026, 7, 1);

    test('num empate fica o período mais cedo', () {
      final melhor = MelhorHora.calcular([
        for (var h = 6; h < 22; h++) hora(h),
      ], dia)!;
      expect(melhor.horaDeInicio, 8);
      expect(melhor.horaDeFim, 11);
      expect(melhor.horas.last.quando.hour, 20);
      expect(melhor.contras, isEmpty);
    });

    test('a trovoada cala o aviso de chuva', () {
      final melhor = MelhorHora.calcular([
        hora(20, codigo: 95, chuva: 90, vento: 31, temperatura: 35, uv: 7.5),
      ], dia)!;
      expect(melhor.contras, [
        ContraDaPraia.trovoada,
        ContraDaPraia.vento,
        ContraDaPraia.calor,
      ]);
      expect(melhor.precisaDeProtecaoSolar, isTrue);
    });

    test('sabe quando o período já começou', () {
      final horas = [for (var h = 14; h < 17; h++) hora(h)];
      expect(
        MelhorHora.calcular(
          horas,
          dia,
          agora: DateTime.utc(2026, 7, 1, 14, 45),
        )!.jaComecou,
        isTrue,
      );
      expect(MelhorHora.calcular(horas, dia)!.jaComecou, isFalse);
      expect(MelhorHora.calcular(horas, somarDias(dia, 1)), isNull);
    });
  });

  group('localidades', () {
    LugarEncontrado lugar(String nome, String codigo, [String? concelho]) =>
        LugarEncontrado(
          nome: nome,
          codigo: codigo,
          coordenadas: const Coordenadas(41, -8),
          concelho: concelho,
          distrito: 'Distrito do Porto',
        );

    test('o nome exato afasta os parecidos, os hotéis e as repetidas', () {
      final escolhidas = escolherLocalidades([
        lugar('Portomar', 'PPL'),
        lugar('Porto', 'PPLA', 'Porto'),
        lugar('Porto', 'ADM2', 'Porto'),
        lugar('Porto', 'HTL'),
      ], ' porto ');
      expect(escolhidas.map((l) => (l.nome, l.regiao)), [
        ('Porto', 'Distrito do Porto'),
      ]);
    });

    test('sem nome exato ficam até 6 parecidos', () {
      final escolhidas = escolherLocalidades([
        for (var i = 0; i < 9; i++) lugar('Vila $i', 'PPL', 'Concelho'),
        lugar('Aeroporto da Vila', 'AIRP'),
      ], 'vila');
      expect(escolhidas, hasLength(6));
      expect(escolhidas.first.regiao, 'Concelho, Distrito do Porto');
    });
  });

  group('reconhecer a mesma praia', () {
    test('cada favorita e cada visita voltam à sua praia', () {
      for (final praia in catalogoIncluido.praias) {
        expect(Favorita.dePraia(praia).praiaEm(catalogoIncluido), praia);
        final visita = Visita.aPraia(praia, data: DateTime.utc(2026));
        expect(visita.praiaEm(catalogoIncluido), praia);
      }
    });
  });

  test('o agrupamento de Peniche é o da captura 08', () {
    const centro = Coordenadas(39.3558, -9.3811);
    final praias = pesquisar(
      catalogoIncluido,
      centro,
      const CriteriosPesquisa(),
    );
    final grupos = agruparPorDistancia(praias, (e) {
      final escala = 256 * pow(2, 9);
      final seno = sin(e.praia.coordenadas.latitude * pi / 180);
      return Point(
        (e.praia.coordenadas.longitude + 180) / 360 * escala,
        (0.5 - log((1 + seno) / (1 - seno)) / (4 * pi)) * escala,
      );
    });
    expect(
      grupos.map((g) => g.itens.length),
      unorderedEquals([30, 9, 7, 3, 8, 14, 6]),
    );
  });
}
