/// O que muda entre ambientes. Dá-se ao compilar, com `--dart-define`.
///
/// Os valores por omissão são os que existem hoje. Nenhum aponta para um
/// servidor que ainda não exista: ver "Configuração" no README.
abstract final class Configuracao {
  /// Provisório: tem de ser igual ao `applicationId` e ao bundle id.
  static const identificador = 'com.example.wavespot';

  /// Ficheiro com a lista de praias. Vazio: só há a lista que vem com a app.
  static const urlPraias = String.fromEnvironment('URL_PRAIAS');

  /// Ficheiro JSON que muda os endereços sem uma versão nova da app.
  static const urlConfiguracao = String.fromEnvironment('URL_CONFIG');

  /// Início dos links partilhados.
  static const baseDosLinks = String.fromEnvironment(
    'BASE_LINKS',
    defaultValue: 'https://personal-z0a10byc.outsystemscloud.com/WaveSpot',
  );

  /// Mosaicos do mapa.
  static const urlMosaicos = String.fromEnvironment(
    'URL_MOSAICOS',
    defaultValue: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
  );
}
