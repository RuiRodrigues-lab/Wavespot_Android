import '../dominio/numeros.dart';
import '../l10n/gerado/app_localizations.dart';

String maiuscula(String texto) =>
    texto.isEmpty ? texto : texto[0].toUpperCase() + texto.substring(1);

String doisDigitos(int valor) => valor.toString().padLeft(2, '0');

/// Dia e mês, como 29/12.
String diaEMes(DateTime dia) =>
    '${doisDigitos(dia.day)}/${doisDigitos(dia.month)}';

/// Data completa, como 29/12/2026.
String dataCompleta(DateTime dia) => '${diaEMes(dia)}/${dia.year}';

/// O domingo é 0 nos textos traduzidos e 7 no Dart.
String indiceDaSemana(DateTime dia) => '${dia.weekday % 7}';

extension NumerosEmTexto on AppLocalizations {
  /// Um número com [casas] decimais fixas: vírgula em português e em
  /// espanhol, ponto em inglês.
  String numero(double valor, [int casas = 0]) {
    final texto = arredondarCasas(valor, casas).toStringAsFixed(casas);
    return localeName.startsWith('en') ? texto : texto.replaceAll('.', ',');
  }

  String temperatura(double graus) => '${numero(graus)} °C';
  String velocidade(double kmh) => '${numero(kmh)} km/h';
  String altura(double metros) => '${numero(metros, 1)} m';

  /// Distância com uma casa decimal, sem a unidade.
  String km(double km) => numero(km, 1);

  /// Avaliação do Google, com uma casa decimal.
  String avaliacaoDoGoogle(double rating) => numero(rating, 1);

  String beachScore(double score) => numero(score, 2);
}
