import 'package:material_ui/material_ui.dart';

import '../l10n/gerado/app_localizations.dart';
import '../tema/cores.dart';

/// Os três separadores. No detalhe aparece sem nenhum ativo.
class BarraDeBaixo extends StatelessWidget {
  const BarraDeBaixo({required this.aoEscolher, this.ativo, super.key});

  final int? ativo;
  final ValueChanged<int> aoEscolher;

  @override
  Widget build(BuildContext context) {
    final textos = AppLocalizations.of(context);
    final separadores = [
      (Icons.search, textos.pesquisar),
      (Icons.favorite_border, textos.favoritos),
      (Icons.info_outline, textos.informacao),
    ];
    return Material(
      color: Cores.cartao,
      shape: const Border(top: BorderSide(color: Cores.borda)),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            for (final (indice, (icone, texto)) in separadores.indexed)
              Expanded(
                child: _Separador(
                  icone: icone,
                  texto: texto,
                  ativo: indice == ativo,
                  aoTocar: () => aoEscolher(indice),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Separador extends StatelessWidget {
  const _Separador({
    required this.icone,
    required this.texto,
    required this.ativo,
    required this.aoTocar,
  });

  final IconData icone;
  final String texto;
  final bool ativo;
  final VoidCallback aoTocar;

  @override
  Widget build(BuildContext context) {
    final cor = ativo ? Cores.primaria : Cores.textoSecundario;
    return Semantics(
      container: true,
      button: true,
      selected: ativo,
      child: InkWell(
        onTap: aoTocar,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 58),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 6),
              Icon(icone, color: cor, size: 24),
              const SizedBox(height: 2),
              // Três palavras curtas lado a lado: crescem até caberem.
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  texto,
                  style: TextStyle(
                    fontSize: 12,
                    letterSpacing: 0,
                    height: 1.3,
                    color: cor,
                    fontWeight: ativo ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ),
              const SizedBox(height: 6),
            ],
          ),
        ),
      ),
    );
  }
}
