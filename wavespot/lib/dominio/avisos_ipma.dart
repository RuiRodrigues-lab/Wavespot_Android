import 'package:collection/collection.dart';
import 'package:meta/meta.dart';

import 'geo.dart';

/// Distritos, que são as zonas de aviso do IPMA.
///
/// Os pontos de referência foram tirados dos limites oficiais e acertam em
/// todas as praias da lista. Cada um é a latitude e a longitude a oeste, em
/// milésimas de grau.
enum Distrito {
  aveiro('AVR', [
    (40627, 8360),
    (41065, 8263),
    (40521, 8783),
    (40928, 8467),
    (40922, 8129),
    (41012, 8646),
    (40807, 8271),
    (40993, 8213),
  ]),
  braganca('BGC', [(41177, 7112), (41641, 7161), (41077, 6781), (41567, 7259)]),
  beja('BJA', [
    (37753, 8808),
    (37675, 7494),
    (38013, 7935),
    (37463, 8797),
    (38202, 7486),
  ]),
  braga('BRG', [
    (41539, 8263),
    (41452, 8544),
    (41599, 8806),
    (41426, 8097),
    (41377, 7973),
    (41767, 8236),
    (41385, 8255),
    (41636, 8696),
    (41594, 7827),
    (41594, 8465),
    (41474, 8775),
    (41516, 7890),
  ]),
  casteloBranco('CBO', [
    (40258, 7581),
    (39797, 7951),
    (40268, 7144),
    (40066, 7805),
    (39723, 8108),
    (40373, 7467),
    (40212, 7745),
    (39978, 7960),
    (39704, 8223),
    (40013, 7799),
    (39626, 8162),
    (40111, 7717),
  ]),
  coimbra('CBR', [
    (40090, 7852),
    (40490, 8792),
    (40265, 7884),
    (40100, 8234),
    (40047, 7950),
    (40347, 7808),
    (40036, 8097),
    (40058, 8891),
    (40046, 7801),
    (40249, 8036),
    (40290, 8213),
    (40085, 7787),
    (40026, 8304),
  ]),
  evora('EVR', [(38213, 7522), (38434, 7350), (38952, 8166)]),
  faro('FAR', [(37439, 8800), (37472, 7477)]),
  guarda('GDA', [
    (40412, 7467),
    (40349, 7093),
    (40979, 7099),
    (40808, 7390),
    (40357, 7781),
    (40288, 7710),
  ]),
  leiria('LRA', [(39919, 8284), (40003, 8914), (39293, 9340), (40021, 8264)]),
  lisboa('LSB', [(38699, 9252), (38862, 9052), (39283, 9336)]),
  portalegre('PTG', [(39488, 7968), (39121, 8126)]),
  porto('PTO', [
    (41120, 8241),
    (41078, 8517),
    (41390, 8245),
    (41463, 8776),
    (41018, 8644),
    (41112, 8065),
    (41072, 8260),
    (41346, 8467),
    (41223, 7897),
    (41327, 7978),
    (41090, 8175),
  ]),
  setubal('STB', [(37862, 8794), (38668, 9020), (38674, 9233)]),
  santarem('STM', [(39483, 8002), (38958, 8522), (39709, 8014), (39630, 8253)]),
  vianaDoCastelo('VCT', [
    (41921, 8442),
    (41636, 8820),
    (41615, 8761),
    (41701, 8749),
    (41650, 8544),
  ]),
  viseu('VIS', [
    (40796, 8256),
    (40596, 8236),
    (41064, 8008),
    (40821, 8012),
    (41089, 8179),
    (41200, 7406),
    (40998, 8171),
    (40526, 7967),
    (41119, 7914),
    (41068, 8261),
    (40937, 8104),
    (40344, 8124),
    (40919, 7514),
    (41084, 8142),
  ]),
  vilaReal('VRL', [
    (41754, 7838),
    (41360, 7925),
    (41378, 7431),
    (41159, 7865),
    (41632, 7247),
    (41563, 7819),
    (41637, 7736),
    (41236, 7537),
    (41249, 7812),
  ]);

  const Distrito(this.codigo, this.referencias);

  /// Código da área no ficheiro do IPMA.
  final String codigo;
  final List<(int, int)> referencias;
}

/// O distrito do ponto de referência mais próximo, ou `null` fora do continente.
Distrito? distritoDe(Coordenadas ponto) {
  Distrito? escolhido;
  var menor = double.infinity;
  for (final distrito in Distrito.values) {
    for (final (latitude, oeste) in distrito.referencias) {
      final norte = latitude / 1000 - ponto.latitude;
      final este = (-oeste / 1000 - ponto.longitude) * 0.77;
      final distancia = norte * norte + este * este;
      if (distancia < menor) {
        menor = distancia;
        escolhido = distrito;
      }
    }
  }
  return menor < 1.5 ? escolhido : null;
}

/// Níveis que contam, do menos para o mais grave. O verde não é um aviso.
enum NivelAviso {
  amarelo('yellow'),
  laranja('orange'),
  vermelho('red');

  const NivelAviso(this.codigo);

  final String codigo;

  static NivelAviso? deCodigo(String codigo) =>
      values.firstWhereOrNull((nivel) => nivel.codigo == codigo);
}

enum TipoAviso {
  agitacaoMaritima('Agitação Marítima'),
  precipitacao('Precipitação'),
  nevoeiro('Nevoeiro'),
  tempoQuente('Tempo Quente'),
  tempoFrio('Tempo Frio'),
  neve('Neve'),
  trovoada('Trovoada'),
  vento('Vento');

  const TipoAviso(this.nome);

  /// Nome no ficheiro do IPMA.
  final String nome;

  static TipoAviso? deNome(String nome) =>
      values.firstWhereOrNull((tipo) => tipo.nome == nome);
}

@immutable
class AvisoIpma {
  const AvisoIpma({
    required this.area,
    required this.nivel,
    required this.nomeDoTipo,
    required this.inicio,
    required this.fim,
    this.texto = '',
  });

  final String area;
  final NivelAviso nivel;

  /// Tal como veio do IPMA, para mostrar um tipo que a app não conheça.
  final String nomeDoTipo;

  /// Em UTC.
  final DateTime inicio;
  final DateTime fim;

  /// Texto livre do IPMA, em português.
  final String texto;

  TipoAviso? get tipo => TipoAviso.deNome(nomeDoTipo);
}

/// Os avisos de um distrito que ainda não acabaram, do mais grave para o menos
/// grave e depois pela hora de início.
///
/// Numa praia fluvial a agitação marítima não interessa.
List<AvisoIpma> avisosEmVigor(
  List<AvisoIpma> avisos, {
  required Distrito distrito,
  required bool mar,
  required DateTime agora,
}) {
  final emVigor = [
    for (final aviso in avisos)
      if (aviso.area == distrito.codigo &&
          aviso.fim.isAfter(agora) &&
          (mar || aviso.tipo != TipoAviso.agitacaoMaritima))
        aviso,
  ];
  mergeSort(
    emVigor,
    compare: (a, b) {
      final porNivel = b.nivel.index.compareTo(a.nivel.index);
      return porNivel != 0 ? porNivel : a.inicio.compareTo(b.inicio);
    },
  );
  return emVigor;
}

/// Os avisos do IPMA para uma praia.
@immutable
class AvisosDaPraia {
  const AvisosDaPraia({
    required this.distrito,
    this.avisos = const [],
    this.semResposta = false,
  });

  /// `null` fora do continente, onde não há avisos a mostrar.
  final Distrito? distrito;
  final List<AvisoIpma> avisos;

  /// O IPMA não respondeu: não haver avisos não quer dizer que não existam.
  final bool semResposta;
}
