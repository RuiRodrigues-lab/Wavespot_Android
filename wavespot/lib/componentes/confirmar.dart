import 'package:material_ui/material_ui.dart';

import '../l10n/gerado/app_localizations.dart';
import '../tema/cores.dart';

/// Pede confirmação antes de apagar algo. Fechar a janela vale como cancelar.
Future<bool> confirmar(
  BuildContext context, {
  required String pergunta,
  required String acao,
}) async {
  final confirmado = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      scrollable: true,
      content: Text(pergunta),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(AppLocalizations.of(context).cancelar),
        ),
        TextButton(
          style: TextButton.styleFrom(foregroundColor: Cores.erro),
          onPressed: () => Navigator.pop(context, true),
          child: Text(acao),
        ),
      ],
    ),
  );
  return confirmado ?? false;
}
