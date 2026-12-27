import 'package:material_ui/material_ui.dart';

import '../../tema/cores.dart';

/// Os três pinos do mapa.
enum TipoDePino {
  praia(Cores.primaria),
  tranquila(Cores.praiaTranquila),
  centro(Cores.centroDaPesquisa);

  const TipoDePino(this.cor);

  final Color cor;
}

/// Pino de 26 x 36 com a ponta no sítio. A praia tranquila leva um visto, para
/// não se distinguir só pela cor.
class Pino extends StatelessWidget {
  const Pino(this.tipo, {this.escala = 1, super.key});

  static const tamanho = Size(26, 36);

  final TipoDePino tipo;
  final double escala;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: tamanho * escala, painter: _PintorDoPino(tipo));
}

class _PintorDoPino extends CustomPainter {
  const _PintorDoPino(this.tipo);

  final TipoDePino tipo;

  /// O desenho do original, em SVG: `M13 1C6.4 1 1 6.4 1 13c0 8.8 12 22 12
  /// 22s12-13.2 12-22C25 6.4 19.6 1 13 1z`.
  static final _contorno = Path()
    ..moveTo(13, 1)
    ..cubicTo(6.4, 1, 1, 6.4, 1, 13)
    ..cubicTo(1, 21.8, 13, 35, 13, 35)
    ..cubicTo(13, 35, 25, 21.8, 25, 13)
    ..cubicTo(25, 6.4, 19.6, 1, 13, 1)
    ..close();

  static final _visto = Path()
    ..moveTo(7.5, 13.5)
    ..lineTo(11.5, 17.5)
    ..lineTo(19, 9.5);

  @override
  void paint(Canvas canvas, Size size) {
    final branco = Paint()
      ..color = Cores.cartao
      ..isAntiAlias = true;
    canvas
      ..scale(size.width / Pino.tamanho.width)
      ..drawPath(_contorno, Paint()..color = tipo.cor)
      ..drawPath(
        _contorno,
        Paint.from(branco)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      );
    if (tipo == TipoDePino.tranquila) {
      canvas.drawPath(
        _visto,
        Paint.from(branco)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    } else {
      canvas.drawCircle(const Offset(13, 13), 5, branco);
    }
  }

  @override
  bool shouldRepaint(_PintorDoPino oldDelegate) => oldDelegate.tipo != tipo;
}

/// Várias praias juntas, com o número.
class CirculoDeGrupo extends StatelessWidget {
  const CirculoDeGrupo(this.numero, {this.lado = 40, super.key});

  final int numero;
  final double lado;

  @override
  Widget build(BuildContext context) => Container(
    width: lado,
    height: lado,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: Cores.primaria,
      shape: BoxShape.circle,
      border: Border.all(color: Cores.cartao, width: lado * 0.075),
      boxShadow: const [
        BoxShadow(
          color: Color(0x59000000),
          blurRadius: 4,
          offset: Offset(0, 1),
        ),
      ],
    ),
    child: Text(
      '$numero',
      // Tem de caber no círculo, que não cresce com a letra.
      textScaler: TextScaler.noScaling,
      style: TextStyle(
        fontSize: lado * 0.35,
        height: 1,
        color: Cores.cartao,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}
