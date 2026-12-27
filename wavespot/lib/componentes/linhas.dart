import 'package:material_ui/material_ui.dart';

import '../tema/cores.dart';
import '../tema/letra.dart';
import '../tema/tema.dart';
import 'cartao.dart';

/// Um nome à esquerda e o seu valor à direita.
class LinhaDeDados extends StatelessWidget {
  const LinhaDeDados(
    this.nome,
    this.valor, {
    this.cor = Cores.texto,
    super.key,
  });

  final String nome;
  final String valor;
  final Color cor;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(
              nome,
              style: Letra.corpo.copyWith(color: Cores.textoSecundario),
            ),
          ),
          const SizedBox(width: 16),
          Flexible(
            child: Text(
              valor,
              textAlign: TextAlign.end,
              style: Letra.corpoForte.copyWith(color: cor),
            ),
          ),
        ],
      ),
    ),
  );
}

/// Cartão com linhas separadas por um traço fino.
class CartaoDeLinhas extends StatelessWidget {
  const CartaoDeLinhas({required this.linhas, this.titulo, super.key});

  final String? titulo;
  final List<Widget> linhas;

  @override
  Widget build(BuildContext context) {
    final todas = [
      if (titulo case final titulo?)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: TituloDeCartao(titulo),
        ),
      ...linhas,
    ];
    return Cartao(
      margemInterior: const EdgeInsets.symmetric(horizontal: margem),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (indice, linha) in todas.indexed) ...[
            if (indice > 0) const Divider(),
            linha,
          ],
        ],
      ),
    );
  }
}

class TituloDeCartao extends StatelessWidget {
  const TituloDeCartao(this.texto, {super.key});

  final String texto;

  @override
  Widget build(BuildContext context) =>
      Semantics(header: true, child: Text(texto, style: Letra.titulo));
}

/// Texto que abre um endereço, como a fonte dos dados.
class Ligacao extends StatelessWidget {
  const Ligacao(this.texto, {required this.aoTocar, super.key});

  final String texto;
  final VoidCallback aoTocar;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.centerLeft,
    child: Semantics(
      link: true,
      child: InkWell(
        onTap: aoTocar,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: ladoDoToque),
          child: Align(
            alignment: Alignment.centerLeft,
            widthFactor: 1,
            child: Text(
              texto,
              style: Letra.nota.copyWith(color: Cores.primaria),
            ),
          ),
        ),
      ),
    ),
  );
}
