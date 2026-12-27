import 'package:material_ui/material_ui.dart';

import '../l10n/gerado/app_localizations.dart';
import '../tema/cores.dart';
import '../tema/letra.dart';
import '../tema/tema.dart';

/// Um cartão com atalhos ao deslizar: para a direita muda a favorita, para a
/// esquerda abre a navegação.
///
/// O cartão volta sempre ao lugar. Se a ação o tirar da lista, é a lista que o
/// deixa de mostrar.
class Deslizavel extends StatelessWidget {
  const Deslizavel({
    required this.chave,
    required this.favorita,
    required this.aoMudarFavorita,
    required this.aoNavegar,
    required this.child,
    super.key,
  });

  final Object chave;
  final bool favorita;
  final VoidCallback aoMudarFavorita;
  final VoidCallback aoNavegar;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final textos = AppLocalizations.of(context);
    return Dismissible(
      key: ValueKey(chave),
      dismissThresholds: const {
        DismissDirection.startToEnd: 0.3,
        DismissDirection.endToStart: 0.3,
      },
      confirmDismiss: (direcao) async {
        direcao == DismissDirection.startToEnd
            ? aoMudarFavorita()
            : aoNavegar();
        return false;
      },
      background: _Fundo(
        cor: Cores.erro,
        icone: favorita ? Icons.heart_broken_outlined : Icons.favorite,
        texto: favorita ? textos.remover : textos.favoritos,
        lado: Alignment.centerLeft,
      ),
      secondaryBackground: _Fundo(
        cor: Cores.primaria,
        icone: Icons.navigation_outlined,
        texto: textos.navegar,
        lado: Alignment.centerRight,
      ),
      child: child,
    );
  }
}

class _Fundo extends StatelessWidget {
  const _Fundo({
    required this.cor,
    required this.icone,
    required this.texto,
    required this.lado,
  });

  final Color cor;
  final IconData icone;
  final String texto;
  final Alignment lado;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Container(
      alignment: lado,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(color: cor, borderRadius: Cantos.cartao),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icone, color: Cores.cartao),
          Text(texto, style: Letra.nota.copyWith(color: Cores.cartao)),
        ],
      ),
    ),
  );
}
