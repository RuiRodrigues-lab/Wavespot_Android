import 'package:material_ui/material_ui.dart';

import '../l10n/gerado/app_localizations.dart';
import '../tema/cores.dart';

/// Põe ou tira dos favoritos.
class Coracao extends StatelessWidget {
  const Coracao({
    required this.cheio,
    required this.aoTocar,
    this.praia,
    super.key,
  });

  final bool cheio;
  final VoidCallback aoTocar;

  /// Nome da praia, quando há várias no ecrã.
  final String? praia;

  @override
  Widget build(BuildContext context) {
    final textos = AppLocalizations.of(context);
    final descricao = switch ((praia, cheio)) {
      (final praia?, true) => textos.removerDosFavoritosPraia(praia),
      (final praia?, false) => textos.adicionarAosFavoritosPraia(praia),
      (null, true) => textos.removerDosFavoritos,
      (null, false) => textos.adicionarAosFavoritos,
    };
    return IconButton(
      onPressed: aoTocar,
      color: Cores.erro,
      icon: Icon(
        cheio ? Icons.favorite : Icons.favorite_border,
        semanticLabel: descricao,
      ),
    );
  }
}
