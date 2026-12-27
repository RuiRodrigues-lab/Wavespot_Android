import 'package:material_ui/material_ui.dart';

import '../dominio/praia.dart';
import '../l10n/gerado/app_localizations.dart';
import '../textos/praias.dart';

/// Fotografia ilustrativa: há uma por tipo de praia, não uma por praia.
class Fotografia extends StatelessWidget {
  const Fotografia(this.tipo, {this.decorativa = false, super.key});

  final TipoPraia tipo;

  /// Nas listas repete-se em todos os cartões e não acrescenta nada a quem ouve.
  final bool decorativa;

  @override
  Widget build(BuildContext context) => Image.asset(
    switch (tipo) {
      TipoPraia.mar => 'assets/imagens/PraiaDeMar.jpg',
      TipoPraia.fluvial => 'assets/imagens/PraiaFluvial.jpg',
    },
    fit: BoxFit.cover,
    cacheWidth: 800,
    excludeFromSemantics: decorativa,
    semanticLabel: decorativa
        ? null
        : AppLocalizations.of(context).descricaoDaImagem(tipo),
  );
}
