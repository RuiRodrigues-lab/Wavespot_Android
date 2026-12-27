import '../dominio/ceu.dart';
import '../dominio/dias.dart';
import '../dominio/geo.dart';
import '../dominio/localidades.dart';
import '../dominio/previsao.dart';
import 'cliente_json.dart';
import 'leitura_json.dart';

const _tempo = 'https://api.open-meteo.com/v1/forecast';
const _mar = 'https://marine-api.open-meteo.com/v1/marine';
const _localidades = 'https://geocoding-api.open-meteo.com/v1/search';

/// Tempo, mar e localidades do Open-Meteo.
///
/// Só recebe coordenadas de praias e nomes escritos pela pessoa. A posição do
/// utilizador nunca pode chegar aqui.
///
/// Os endereços são escritos à mão porque o `Uri` do Dart trocaria as vírgulas
/// por `%2C`.
class OpenMeteoApi {
  const OpenMeteoApi(this._cliente);

  final ClienteJson _cliente;

  /// Tempo de agora, próximas 48 horas e 7 dias, na hora local da praia.
  Future<PrevisaoTempo> previsao(Coordenadas praia) async {
    final resposta = await _cliente.ler(
      Uri.parse(
        '$_tempo?latitude=${praia.latitude}&longitude=${praia.longitude}'
        '&current=temperature_2m,wind_speed_10m,weather_code'
        '&daily=weather_code,temperature_2m_max,temperature_2m_min,'
        'wind_speed_10m_max,uv_index_max,sunrise,sunset'
        '&hourly=temperature_2m,precipitation_probability,weather_code,'
        'wind_speed_10m,uv_index,is_day&forecast_hours=48'
        '&timezone=auto&forecast_days=7',
      ),
    );
    return _lerPrevisao(objeto(resposta));
  }

  /// Ondas, temperatura da água e altura do mar.
  Future<PrevisaoMar> mar(Coordenadas praia) async {
    final resposta = await _cliente.ler(
      Uri.parse(
        '$_mar?latitude=${praia.latitude}&longitude=${praia.longitude}'
        '&current=wave_height,sea_surface_temperature'
        '&hourly=sea_level_height_msl,wave_height,wave_period,wave_direction'
        '&timezone=auto&timeformat=unixtime&forecast_days=3',
      ),
    );
    return _lerMar(objeto(resposta));
  }

  /// O tempo de agora em várias praias, num só pedido.
  Future<List<CondicoesTempo>> agora(List<Coordenadas> praias) => _varias(
    praias,
    '&current=temperature_2m,wind_speed_10m,weather_code',
    (lugar) {
      final agora = objeto(lugar['current']);
      return _condicoes(
        decimal(agora['temperature_2m']),
        decimal(agora['wind_speed_10m']),
        inteiro(agora['weather_code']),
      );
    },
  );

  /// A máxima, o vento máximo e o céu de um [dia] em várias praias.
  Future<List<CondicoesTempo>> noDia(List<Coordenadas> praias, DateTime dia) {
    final data = diaDe(dia).toIso8601String().substring(0, 10);
    return _varias(
      praias,
      '&daily=temperature_2m_max,wind_speed_10m_max,weather_code'
      '&start_date=$data&end_date=$data',
      (lugar) {
        final dias = objeto(lugar['daily']);
        return _condicoes(
          decimalEm(dias, 'temperature_2m_max', 0),
          decimalEm(dias, 'wind_speed_10m_max', 0),
          decimalEm(dias, 'weather_code', 0)?.toInt(),
        );
      },
    );
  }

  /// Lugares em Portugal com um nome parecido com [nome].
  Future<List<LugarEncontrado>> lugares(String nome) async {
    final resposta = await _cliente.ler(
      Uri.parse(
        '$_localidades?name=${Uri.encodeQueryComponent(nome.trim())}'
        '&count=20&language=pt&countryCode=PT&format=json',
      ),
    );
    return [
      for (final lugar in lista(objeto(resposta)['results']).map(objeto))
        if ((decimal(lugar['latitude']), decimal(lugar['longitude'])) case (
          final latitude?,
          final longitude?,
        ))
          LugarEncontrado(
            nome: texto(lugar['name']),
            codigo: texto(lugar['feature_code']),
            coordenadas: Coordenadas(latitude, longitude),
            distrito: texto(lugar['admin1']),
            concelho: texto(lugar['admin2']),
          ),
    ];
  }

  Future<List<CondicoesTempo>> _varias(
    List<Coordenadas> praias,
    String campos,
    CondicoesTempo Function(Json lugar) ler,
  ) async {
    if (praias.isEmpty) return const [];
    final latitudes = praias.map((p) => p.latitude.toStringAsFixed(4));
    final longitudes = praias.map((p) => p.longitude.toStringAsFixed(4));
    final resposta = await _cliente.ler(
      Uri.parse(
        '$_tempo?latitude=${latitudes.join(',')}'
        '&longitude=${longitudes.join(',')}$campos&timezone=auto',
      ),
    );
    // Com uma só praia vem um objeto e com várias vem uma lista.
    final lugares = resposta is List ? resposta : [resposta];
    if (lugares.length != praias.length) {
      throw const FalhaDoServico('faltam praias na resposta');
    }
    return [for (final lugar in lugares) ler(objeto(lugar))];
  }

  static CondicoesTempo _condicoes(
    double? temperatura,
    double? vento,
    int? codigo,
  ) {
    if (temperatura == null || vento == null) {
      throw const FalhaDoServico('sem temperatura ou vento');
    }
    return CondicoesTempo(
      temperatura: temperatura,
      vento: vento,
      ceu: EstadoCeu.deCodigo(codigo),
    );
  }

  static PrevisaoTempo _lerPrevisao(Json dados) {
    final agora = objeto(dados['current']);
    final temperatura = decimal(agora['temperature_2m']);
    if (temperatura == null) throw const FalhaDoServico('sem temperatura');
    final dias = objeto(dados['daily']);
    final horas = objeto(dados['hourly']);
    return PrevisaoTempo(
      quando: _horaDoSitio(agora['time']),
      temperatura: temperatura,
      vento: decimal(agora['wind_speed_10m']),
      ceu: EstadoCeu.deCodigo(inteiro(agora['weather_code'])),
      dias: [
        for (final (i, data) in lista(dias['time']).indexed)
          if (_horaDoSitio(data) case final dia?)
            DiaPrevisto(
              data: dia,
              ceu: EstadoCeu.deCodigo(
                decimalEm(dias, 'weather_code', i)?.toInt(),
              ),
              maxima: decimalEm(dias, 'temperature_2m_max', i),
              minima: decimalEm(dias, 'temperature_2m_min', i),
              vento: decimalEm(dias, 'wind_speed_10m_max', i),
              uv: decimalEm(dias, 'uv_index_max', i),
              nascerDoSol: _horaEm(dias, 'sunrise', i),
              porDoSol: _horaEm(dias, 'sunset', i),
            ),
      ],
      horas: [
        for (final (i, data) in lista(horas['time']).indexed)
          if (_horaDoSitio(data) case final quando?)
            HoraPrevista(
              quando: quando,
              comSol: decimalEm(horas, 'is_day', i) == 1,
              temperatura: decimalEm(horas, 'temperature_2m', i),
              vento: decimalEm(horas, 'wind_speed_10m', i),
              chuva: decimalEm(horas, 'precipitation_probability', i),
              uv: decimalEm(horas, 'uv_index', i),
              codigo: decimalEm(horas, 'weather_code', i)?.toInt(),
            ),
      ],
    );
  }

  static PrevisaoMar _lerMar(Json dados) {
    final agora = objeto(dados['current']);
    final horas = objeto(dados['hourly']);
    return PrevisaoMar(
      fuso: Duration(seconds: inteiro(dados['utc_offset_seconds']) ?? 0),
      alturaDasOndas: decimal(agora['wave_height']),
      temperaturaDaAgua: decimal(agora['sea_surface_temperature']),
      horas: [
        for (final (i, segundos) in lista(horas['time']).indexed)
          if (inteiro(segundos) case final segundos?)
            HoraDoMar(
              instante: DateTime.fromMillisecondsSinceEpoch(
                segundos * 1000,
                isUtc: true,
              ),
              nivel: decimalEm(horas, 'sea_level_height_msl', i),
              alturaDasOndas: decimalEm(horas, 'wave_height', i),
              periodo: decimalEm(horas, 'wave_period', i),
              graus: decimalEm(horas, 'wave_direction', i),
            ),
      ],
    );
  }

  static DateTime? _horaEm(Json dados, String campo, int i) {
    final valores = lista(dados[campo]);
    return i < valores.length ? _horaDoSitio(valores[i]) : null;
  }

  /// `2026-12-27T18:45` e `2026-12-27` já estão na hora do sítio: o Z só evita
  /// que o Dart os tome pela hora do telefone.
  static DateTime? _horaDoSitio(Object? valor) {
    if (valor is! String) return null;
    return DateTime.tryParse(
      valor.contains('T') ? '${valor}Z' : '${valor}T00:00Z',
    );
  }
}
