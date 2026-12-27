import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:wavespot/dados/avisos_repositorio.dart';
import 'package:wavespot/dados/cliente_json.dart';
import 'package:wavespot/dados/ipma_api.dart';
import 'package:wavespot/dados/open_meteo_api.dart';
import 'package:wavespot/dados/tempo_repositorio.dart';
import 'package:wavespot/dominio/condicoes_praia.dart';
import 'package:wavespot/dominio/geo.dart';
import 'package:wavespot/dominio/melhor_hora.dart';
import 'package:wavespot/dominio/ondas.dart';
import 'package:wavespot/dominio/pesquisa.dart';
import 'package:wavespot/dominio/sugestoes.dart';
import 'package:wavespot/l10n/gerado/app_localizations.dart';
import 'package:wavespot/textos/avisos.dart';
import 'package:wavespot/textos/comuns.dart';
import 'package:wavespot/textos/ondas.dart';
import 'package:wavespot/textos/tempo.dart';

import '../apoio/vetores.dart';

http.Response json(Object? dados) => http.Response.bytes(
  utf8.encode(jsonEncode(dados)),
  200,
  headers: {'content-type': 'application/json'},
);

void main() {
  group('tempo do detalhe', () {
    final respostas =
        lerVetor('tempo_respostas_api.json') as Map<String, dynamic>;
    for (final caso in lerCasos('tempo_esperado.json')) {
      test('${caso['caso']} em ${caso['lingua']}', () async {
        final nome = caso['caso'] as String;
        final deMar = !nome.contains('fluvial');
        final marEmBaixo = nome.contains('em baixo');
        final pedidos = <String>[];
        final repositorio = TempoRepositorio(
          OpenMeteoApi(
            ClienteJson(
              MockClient((pedido) async {
                pedidos.add('${pedido.url}');
                if (pedido.url.host.startsWith('marine')) {
                  return marEmBaixo
                      ? http.Response('', 503)
                      : json(respostas['falesia_mar']);
                }
                return json(
                  respostas[deMar ? 'falesia_tempo' : 'piodao_tempo'],
                );
              }),
            ),
          ),
          relogio: () => DateTime.parse(caso['agora'] as String),
        );
        final endereco = Uri.parse((caso['pedidos'] as List).first as String);
        final condicoes = await repositorio.daPraia(
          Coordenadas(
            double.parse(endereco.queryParameters['latitude']!),
            double.parse(endereco.queryParameters['longitude']!),
          ),
          mar: deMar,
        );
        expect(pedidos, unorderedEquals(caso['pedidos'] as List));
        expect(
          _comoNoOriginal(condicoes, textosEm(caso['lingua'] as String)),
          caso['esperado'],
        );
      });
    }

    test('sem resposta do tempo lança uma falha, nunca outro erro', () async {
      for (final resposta in [
        http.Response('', 500),
        http.Response('<html>', 200),
        json(<String, Object?>{}),
        json([1, 2]),
      ]) {
        final repositorio = TempoRepositorio(
          OpenMeteoApi(ClienteJson(MockClient((_) async => resposta))),
        );
        await expectLater(
          repositorio.daPraia(const Coordenadas(37, -8), mar: true),
          throwsA(isA<FalhaDoServico>()),
        );
      }
    });
  });

  group('sugestões', () {
    const centros = {'peniche': Coordenadas(39.3558, -9.3811)};
    final casos = lerCasos('sugestoes_esperado.json');
    for (final caso in casos) {
      test('${caso['dia']} em ${caso['lingua']}', () async {
        // Só o caso em português traz a resposta usada nesse dia.
        final resposta = casos.firstWhere(
          (c) => c['dia'] == caso['dia'] && c['resposta'] != null,
        )['resposta'];
        final hoje = caso['dia'] == 'hoje';
        final raio = caso['raioKm'] as int;
        final pedidos = <String>[];
        final repositorio = TempoRepositorio(
          OpenMeteoApi(
            ClienteJson(
              MockClient((pedido) async {
                pedidos.add('${pedido.url}');
                return json(resposta);
              }),
            ),
          ),
        );
        final candidatas = escolherCandidatas(
          pesquisar(
            catalogoIncluido,
            centros[caso['centro']]!,
            CriteriosPesquisa(raioKm: raio),
          ),
          raio,
        );
        Future<List<Sugestao>> sugerir() async => escolherSugestoes(
          candidatas,
          await repositorio.dasPraias([
            for (final c in candidatas) c.encontrada.praia.coordenadas,
          ], dia: hoje ? null : DateTime.parse(caso['dia'] as String)),
        );
        final sugestoes = await sugerir();
        final textos = textosEm(caso['lingua'] as String);
        expect([
          for (final Sugestao(:encontrada, :tempo) in sugestoes)
            {
              'Id': encontrada.praia.id,
              'NomePraia': encontrada.praia.nome,
              'Distancia': encontrada.distanciaKm,
              'BeachScore': encontrada.praia.beachScore,
              'Tempo': hoje
                  ? textos.tempoComVento(tempo)
                  : textos.maximaComVento(tempo),
            },
        ], caso['esperado']);
        // À segunda vez vem da memória.
        await sugerir();
        expect(pedidos, [caso['pedido']]);
      });
    }

    test('com uma só praia a resposta é um objeto', () async {
      final repositorio = TempoRepositorio(
        OpenMeteoApi(
          ClienteJson(
            MockClient(
              (_) async => json({
                'current': {
                  'temperature_2m': -2.5,
                  'wind_speed_10m': 3,
                  'weather_code': 71,
                },
              }),
            ),
          ),
        ),
      );
      final tempos = await repositorio.dasPraias([const Coordenadas(40, -7)]);
      expect(
        textosEm('pt-PT').tempoComVento(tempos.single),
        '-2 °C, neve · vento 3 km/h',
      );
    });
  });

  group('avisos do IPMA', () {
    final resposta = lerVetor('avisos_resposta_api_inventada.json');
    for (final caso in lerCasos('avisos_esperado.json')) {
      test('${caso['caso']} em ${caso['lingua']}', () async {
        final semInternet = (caso['caso'] as String).contains('internet');
        final agora = DateTime.parse(caso['agora'] as String);
        final repositorio = AvisosRepositorio(
          IpmaApi(
            ClienteJson(
              MockClient(
                (_) async => semInternet
                    ? throw http.ClientException('sem rede')
                    : json(resposta),
              ),
            ),
          ),
          relogio: () => agora,
        );
        final avisos = await repositorio.daPraia(
          Coordenadas(
            (caso['latitude'] as num).toDouble(),
            (caso['longitude'] as num).toDouble(),
          ),
          mar: caso['mar'] as bool,
        );
        final textos = textosEm(caso['lingua'] as String);
        expect({
          'Avisos': [
            for (final aviso in avisos.avisos)
              {
                'Nivel': aviso.nivel.name,
                'Titulo': textos.tituloDoAviso(aviso),
                // Em dezembro a hora de Lisboa é a de UTC.
                'Quando': textos.quandoEOAviso(
                  aviso,
                  agora,
                  paraLocal: (instante) => instante,
                ),
                'Texto': textos.textoDoAviso(aviso),
              },
          ],
          'Resumo': textos.contarAvisos(avisos),
          'Zona': switch (avisos.distrito) {
            final distrito? => textos.zona(distrito),
            null => '',
          },
        }, caso['esperado']);
      });
    }

    test('lê o formato real do IPMA', () async {
      final api = IpmaApi(
        ClienteJson(
          MockClient(
            (_) async => json(lerVetor('avisos_exemplo_real_ipma.json')),
          ),
        ),
      );
      await expectLater(api.avisos(), completes);
    });

    test('sem rede valem os já lidos que ainda estejam em vigor', () async {
      var agora = DateTime.utc(2026, 12, 27, 12);
      var pedidos = 0;
      final repositorio = AvisosRepositorio(
        IpmaApi(
          ClienteJson(
            MockClient(
              (_) async => pedidos++ == 0
                  ? json(resposta)
                  : throw http.ClientException('sem rede'),
            ),
          ),
        ),
        relogio: () => agora,
      );
      Future<int> avisos() async => (await repositorio.daPraia(
        const Coordenadas(37.083398, -8.159139),
        mar: true,
      )).avisos.length;
      expect(await avisos(), 3);
      agora = agora.add(const Duration(minutes: 19));
      expect(await avisos(), 3);
      expect(pedidos, 1);
      agora = DateTime.utc(2026, 12, 28, 7); // a agitação acabou às 6h
      expect(await avisos(), 2);
      expect(pedidos, 2);
    });
  });
}

/// Os mesmos campos que o script do OutSystems devolve.
Map<String, Object?> _comoNoOriginal(CondicoesPraia c, AppLocalizations t) {
  final hoje = c.hoje;
  return {
    'Lido': true,
    'Agora': t.tempoResumido(c.tempo.temperatura, c.tempo.ceu),
    'MinimaMaxima': t.minimaMaxima(hoje!),
    'Vento': t.velocidade(c.tempo.vento!),
    'IndiceUV': t.indiceUv(hoje.uv!),
    'Ondas': switch (c.mar?.alturaDasOndas) {
      final ondas? => t.altura(ondas),
      null => '',
    },
    'Agua': switch (c.mar?.temperaturaDaAgua) {
      final agua? => t.temperatura(agua),
      null => '',
    },
    'MareCheia': switch (c.mareCheia) {
      final mare? => t.mare(mare),
      null => '',
    },
    'MareVazia': switch (c.mareVazia) {
      final mare? => t.mare(mare),
      null => '',
    },
    'NascerSol': t.horaEMinutos(hoje.nascerDoSol!),
    'PorSol': t.horaEMinutos(hoje.porDoSol!),
    'Dias': [
      for (final (i, dia) in c.tempo.dias.indexed)
        {
          'Dia': t.nomeDoDiaPrevisto(i, dia.data),
          'Resumo': maiuscula(t.ceu(dia.ceu!.name)),
          'Maxima': t.temperatura(dia.maxima!),
          'Detalhe': t.ventoEUv(dia),
        },
    ],
    'Horas': {
      'Hoje': _horas(c.horasDeHoje, t),
      'Amanha': _horas(c.horasDeAmanha, t),
    },
    'Surf': {
      'Hoje': _surf(c.ondasDeHoje, t),
      'Amanha': _surf(c.ondasDeAmanha, t),
    },
  };
}

Map<String, Object?> _horas(MelhorHora? m, AppLocalizations t) => {
  'Titulo': m == null ? '' : t.tituloDoPeriodo(m),
  'Detalhe': m == null ? '' : t.detalheDoPeriodo(m),
  'Aviso': m == null ? '' : t.avisoDoPeriodo(m),
  'Horas': [
    if (m != null)
      for (final (i, hora) in m.horas.indexed)
        {
          'Hora': t.horaCurta('${hora.quando.hour}'),
          'Temperatura': t.valorDaHora(hora.temperatura),
          'Vento': t.valorDaHora(hora.vento),
          'Chuva': t.valorDaHora(hora.chuva),
          'UV': t.valorDaHora(hora.uv),
          'Boa': m.fazParteDoPeriodo(i),
          'Descricao': t.horaPorExtenso(hora),
        },
  ],
};

Map<String, Object?> _surf(OndasDoDia? o, AppLocalizations t) => {
  'Resumo': o == null ? '' : t.resumoDasOndas(o),
  'Detalhe': o == null ? '' : t.detalheDasOndas(o),
  'Horas': [
    if (o != null)
      for (final hora in o.horas)
        {
          'Hora': t.horaCurta('${hora.hora}'),
          'Altura': t.altura(hora.altura),
          'Periodo': '${t.numero(hora.periodo)} s',
          'Direcao': t.rumoSigla(hora.rumo.name),
          'Vento': hora.forca.name,
          'Descricao': t.ondaPorExtenso(hora),
        },
  ],
};
