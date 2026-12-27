import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/gerado/app_localizations.dart';
import '../rotas.dart';

/// A lupa do cabeçalho.
class IrParaAPesquisa extends StatelessWidget {
  const IrParaAPesquisa({super.key});

  @override
  Widget build(BuildContext context) => IconButton(
    onPressed: () => context.go(Rotas.pesquisar),
    icon: Icon(
      Icons.search,
      size: 28,
      semanticLabel: AppLocalizations.of(context).irParaAPesquisa,
    ),
  );
}
