import 'package:material_ui/material_ui.dart';

import '../dominio/praia.dart';
import '../tema/letra.dart';
import '../tema/tema.dart';
import 'cartao.dart';
import 'coracao.dart';
import 'fotografia.dart';

/// Uma praia numa lista: fotografia, nome, coração e o que cada lista
/// acrescentar em [linhas].
class CartaoDePraia extends StatelessWidget {
  const CartaoDePraia({
    required this.nome,
    required this.tipo,
    required this.favorita,
    required this.aoTocar,
    required this.aoMudarFavorita,
    required this.linhas,
    super.key,
  });

  final String nome;
  final TipoPraia tipo;
  final bool favorita;
  final VoidCallback aoTocar;
  final VoidCallback aoMudarFavorita;
  final List<Widget> linhas;

  @override
  Widget build(BuildContext context) => Cartao(
    margemInterior: EdgeInsets.zero,
    aoTocar: aoTocar,
    child: Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: Cantos.pequeno,
                child: SizedBox(
                  width: 96,
                  height: 112,
                  child: Fotografia(tipo, decorativa: true),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      // Deixa livre o canto do coração.
                      padding: const EdgeInsets.only(right: 36, bottom: 2),
                      child: Text(nome, style: Letra.titulo),
                    ),
                    ...linhas,
                  ],
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: 0,
          right: 0,
          child: Coracao(
            cheio: favorita,
            praia: nome,
            aoTocar: aoMudarFavorita,
          ),
        ),
      ],
    ),
  );
}
