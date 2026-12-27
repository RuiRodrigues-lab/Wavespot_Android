import 'dart:convert';
import 'dart:io';

import 'package:wavespot/dados/leitor_praias.dart';
import 'package:wavespot/dominio/catalogo.dart';
import 'package:wavespot/l10n/gerado/app_localizations.dart';
import 'package:wavespot/l10n/gerado/app_localizations_en.dart';
import 'package:wavespot/l10n/gerado/app_localizations_es.dart';
import 'package:wavespot/l10n/gerado/app_localizations_pt.dart';

/// Lê um dos ficheiros de `test/vetores`, que são cópias dos do handover.
///
/// Se um teste falhar, o que está errado é o código: nunca mudar o esperado.
dynamic lerVetor(String nome) =>
    jsonDecode(File('test/vetores/$nome').readAsStringSync());

List<Map<String, dynamic>> lerCasos(String nome) =>
    (lerVetor(nome) as List<dynamic>).cast<Map<String, dynamic>>();

/// As 1258 praias que vêm com a app.
final catalogoIncluido = CatalogoPraias(
  lerListaDePraias(File('assets/praias.json').readAsStringSync()),
);

AppLocalizations textosEm(String lingua) => switch (lingua) {
  'en-GB' => AppLocalizationsEn(),
  'es-ES' => AppLocalizationsEs(),
  _ => AppLocalizationsPt(),
};
