import 'package:material_ui/material_ui.dart';

import '../tema/cores.dart';
import '../tema/letra.dart';
import '../tema/tema.dart';

/// Etiqueta pequena e arredondada, como "Praia tranquila".
class Etiqueta extends StatelessWidget {
  const Etiqueta(
    this.texto, {
    this.fundo = Cores.borda,
    this.cor = Cores.texto,
    super.key,
  });

  const Etiqueta.boa(this.texto, {super.key})
    : fundo = Cores.bomFundo,
      cor = Cores.bomTexto;

  const Etiqueta.visita(this.texto, {super.key})
    : fundo = Cores.visitaFundo,
      cor = Cores.visitaTexto;

  final String texto;
  final Color fundo;
  final Color cor;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(color: fundo, borderRadius: Cantos.cartao),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      child: Text(
        texto,
        style: Letra.nota.copyWith(color: cor, fontWeight: FontWeight.w600),
      ),
    ),
  );
}

/// Um aviso da app, a laranja claro.
class CaixaDeAviso extends StatelessWidget {
  const CaixaDeAviso(this.texto, {super.key});

  final String texto;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(horizontal: margem, vertical: 12),
    decoration: const BoxDecoration(
      color: Cores.avisoFundo,
      borderRadius: Cantos.cartao,
    ),
    child: Text(texto, style: Letra.corpo.copyWith(color: Cores.avisoTexto)),
  );
}

/// Sem nada para mostrar: o desenho do surfista e uma frase.
class EstadoVazio extends StatelessWidget {
  const EstadoVazio(this.texto, {this.acao, super.key});

  final String texto;
  final Widget? acao;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 32, horizontal: margem),
    child: Column(
      children: [
        Image.asset(
          'assets/imagens/surfing.png',
          height: 120,
          excludeFromSemantics: true,
        ),
        const SizedBox(height: 16),
        Text(texto, textAlign: TextAlign.center, style: Letra.corpo),
        if (acao case final acao?) ...[const SizedBox(height: 16), acao],
      ],
    ),
  );
}

/// Algo falhou e pode tentar-se outra vez.
class FalhaComRepetir extends StatelessWidget {
  const FalhaComRepetir({
    required this.texto,
    required this.repetir,
    required this.aoRepetir,
    super.key,
  });

  final String texto;
  final String repetir;
  final VoidCallback aoRepetir;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(texto, style: Letra.corpo),
      const SizedBox(height: 12),
      OutlinedButton(onPressed: aoRepetir, child: Text(repetir)),
    ],
  );
}
