import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'componentes/faixa_de_mensagens.dart';
import 'estado/lingua.dart';
import 'l10n/gerado/app_localizations.dart';
import 'l10n/lingua.dart';
import 'regresso.dart';
import 'router.dart';
import 'tema/tema.dart';

class WaveSpotApp extends ConsumerWidget {
  const WaveSpotApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => MaterialApp.router(
    title: 'WaveSpot',
    debugShowCheckedModeBanner: false,
    // Sempre clara, mesmo com o telefone em modo escuro.
    theme: temaClaro(),
    themeMode: ThemeMode.light,
    locale: ref.watch(linguaProvider).locale,
    supportedLocales: [for (final lingua in Lingua.values) lingua.locale],
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    routerConfig: ref.watch(routerProvider),
    builder: (_, ecra) => VigiarRegresso(child: FaixaDeMensagens(child: ecra!)),
  );
}
