import 'package:material_ui/material_ui.dart';

/// Cabeçalho branco, com o título ao centro.
class Cabecalho extends StatelessWidget implements PreferredSizeWidget {
  const Cabecalho(this.titulo, {this.aEsquerda, this.aDireita, super.key});

  final String titulo;
  final Widget? aEsquerda;
  final Widget? aDireita;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) => AppBar(
    automaticallyImplyLeading: false,
    leading: aEsquerda,
    title: Semantics(header: true, child: Text(titulo)),
    actions: [?aDireita],
    actionsPadding: const EdgeInsets.only(right: 4),
  );
}
