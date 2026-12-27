import 'package:material_ui/material_ui.dart';

import '../tema/cores.dart';
import '../tema/tema.dart';

/// Superfície branca com borda fina. Com [aoTocar], toda ela responde ao toque.
class Cartao extends StatelessWidget {
  const Cartao({
    required this.child,
    this.aoTocar,
    this.margemInterior = const EdgeInsets.all(margem),
    this.borda = const BorderSide(color: Cores.borda),
    this.elevacao = 0,
    super.key,
  });

  final Widget child;
  final VoidCallback? aoTocar;
  final EdgeInsetsGeometry margemInterior;
  final BorderSide borda;
  final double elevacao;

  @override
  Widget build(BuildContext context) {
    final conteudo = Padding(padding: margemInterior, child: child);
    return Material(
      color: Cores.cartao,
      elevation: elevacao,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: Cantos.cartao, side: borda),
      child: aoTocar == null
          ? conteudo
          : InkWell(onTap: aoTocar, child: conteudo),
    );
  }
}
