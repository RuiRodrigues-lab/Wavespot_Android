import 'package:material_ui/material_ui.dart';

import '../../l10n/gerado/app_localizations.dart';
import '../../tema/cores.dart';
import '../../tema/letra.dart';

/// Diz que praia saiu e deixa voltar atrás. Fica até a pessoa a fechar, para
/// haver tempo de a ler e de lhe tocar.
class BarraDeAnular extends StatelessWidget {
  const BarraDeAnular({
    required this.texto,
    required this.aoAnular,
    required this.aoFechar,
    super.key,
  });

  final String texto;
  final VoidCallback aoAnular;
  final VoidCallback aoFechar;

  @override
  Widget build(BuildContext context) {
    final textos = AppLocalizations.of(context);
    return Semantics(
      container: true,
      liveRegion: true,
      child: Material(
        color: Cores.anularFundo,
        child: Padding(
          padding: const EdgeInsets.only(left: 16, right: 4),
          child: Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    texto,
                    style: Letra.corpo.copyWith(color: Cores.cartao),
                  ),
                ),
              ),
              TextButton(
                onPressed: aoAnular,
                style: TextButton.styleFrom(foregroundColor: Cores.anularAcao),
                child: Text(textos.anular),
              ),
              IconButton(
                onPressed: aoFechar,
                color: Cores.cartao,
                icon: Icon(Icons.close, semanticLabel: textos.fechar),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
