import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../tema/cores.dart';
import '../tema/tema.dart';

/// Escolha de uma opção entre poucas, todas à vista.
///
/// Os textos partem de linha em vez de ficarem cortados com letra grande. Com
/// [desliza], cada opção tem a largura de que precisa e a fila desliza.
class Segmentado<T> extends StatelessWidget {
  const Segmentado({
    required this.opcoes,
    required this.escolhida,
    required this.aoEscolher,
    required this.descricao,
    this.desliza = false,
    super.key,
  });

  final List<(T, String)> opcoes;
  final T escolhida;
  final ValueChanged<T> aoEscolher;

  /// O que se está a escolher, para quem usa leitor de ecrã.
  final String descricao;
  final bool desliza;

  @override
  Widget build(BuildContext context) {
    final fila = IntrinsicHeight(
      child: Row(
        mainAxisSize: desliza ? MainAxisSize.min : MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (indice, (valor, texto)) in opcoes.indexed) ...[
            if (indice > 0) const VerticalDivider(color: Cores.primaria),
            if (desliza)
              _opcao(valor, texto)
            else
              Expanded(child: _opcao(valor, texto)),
          ],
        ],
      ),
    );
    final moldura = Material(
      color: Cores.cartao,
      clipBehavior: Clip.antiAlias,
      shape: const RoundedRectangleBorder(
        borderRadius: Cantos.cartao,
        side: BorderSide(color: Cores.primaria),
      ),
      child: fila,
    );
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: descricao,
      child: desliza
          ? SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: moldura,
            )
          : moldura,
    );
  }

  Widget _opcao(T valor, String texto) {
    final ativa = valor == escolhida;
    return Semantics(
      button: true,
      inMutuallyExclusiveGroup: true,
      selected: ativa,
      child: Ink(
        color: ativa ? Cores.primaria : null,
        child: InkWell(
          onTap: ativa ? null : () => aoEscolher(valor),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: ladoDoToque,
              minWidth: desliza ? 64 : 0,
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: desliza ? 14 : math.min(6, 24 / opcoes.length),
                vertical: 6,
              ),
              child: Center(
                widthFactor: 1,
                child: Text(
                  texto,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    letterSpacing: 0,
                    height: 1.25,
                    color: ativa ? Cores.cartao : Cores.primaria,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
