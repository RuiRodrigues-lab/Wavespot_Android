import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../dominio/catalogo.dart';
import '../estado/catalogo.dart';
import '../l10n/gerado/app_localizations.dart';
import 'caixas.dart';

/// Espera pela lista de praias, que só demora na primeira abertura.
class ComCatalogo extends ConsumerWidget {
  const ComCatalogo({required this.construir, super.key});

  final Widget Function(BuildContext context, CatalogoPraias catalogo)
  construir;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textos = AppLocalizations.of(context);
    return switch (ref.watch(catalogoProvider)) {
      AsyncValue(:final value?) => construir(context, value),
      AsyncError() => SingleChildScrollView(
        child: EstadoVazio(
          textos.naoFoiPossivelLerAsPraias,
          acao: OutlinedButton(
            onPressed: () => ref.invalidate(catalogoProvider),
            child: Text(textos.tentarDeNovo),
          ),
        ),
      ),
      _ => Center(
        child: CircularProgressIndicator(semanticsLabel: textos.aCarregar),
      ),
    };
  }
}
