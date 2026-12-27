import 'dart:ui';

/// As cores do WaveSpot. A app é sempre clara.
abstract final class Cores {
  static const primaria = Color(0xff0b7285);
  static const fundo = Color(0xfffafafa);
  static const cartao = Color(0xffffffff);
  static const borda = Color(0xffe4e4e7);
  static const texto = Color(0xff18181b);
  static const textoSecundario = Color(0xff52525b);
  static const erro = Color(0xffdc2020);
  static const sucesso = Color(0xff29823b);

  static const bomFundo = Color(0xffe6f4ea);
  static const bomTexto = Color(0xff1e6b34);
  static const avisoFundo = Color(0xfffff4e0);
  static const avisoTexto = Color(0xff7a4100);
  static const visitaFundo = Color(0xffe7f5ff);
  static const visitaTexto = Color(0xff1864ab);
  static const ventoForte = Color(0xffa61e1e);

  static const anularFundo = Color(0xff212529);
  static const anularAcao = Color(0xff74c0fc);

  static const praiaTranquila = Color(0xff2b8a3e);
  static const centroDaPesquisa = Color(0xffc92a2a);
}

/// As três cores de um aviso do IPMA.
typedef CoresDeAviso = ({Color fundo, Color barra, Color texto});

const CoresDeAviso ipmaAmarelo = (
  fundo: Color(0xfffff3bf),
  barra: Color(0xfff2c200),
  texto: Color(0xff5c4400),
);
const CoresDeAviso ipmaLaranja = (
  fundo: Color(0xffffe3c7),
  barra: Color(0xffe8590c),
  texto: Color(0xff6b2c00),
);
const CoresDeAviso ipmaVermelho = (
  fundo: Color(0xffffe0e0),
  barra: Color(0xffc92a2a),
  texto: Color(0xff7a1313),
);
