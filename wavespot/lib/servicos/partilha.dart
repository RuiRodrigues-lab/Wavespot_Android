import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

enum ResultadoDaPartilha { aberta, copiada, falhou }

abstract interface class Partilha {
  /// Abre a partilha do telefone com o [texto] e o [link].
  ///
  /// [origem] é o botão tocado: no iPad a janela abre a partir dele.
  Future<ResultadoDaPartilha> partilhar(String texto, Uri link, {Rect? origem});
}

class PartilhaDoTelefone implements Partilha {
  const PartilhaDoTelefone();

  @override
  Future<ResultadoDaPartilha> partilhar(
    String texto,
    Uri link, {
    Rect? origem,
  }) async {
    try {
      await SharePlus.instance.share(
        ShareParams(
          text: '$texto\n$link',
          subject: texto,
          sharePositionOrigin: origem,
        ),
      );
      return ResultadoDaPartilha.aberta;
    } on PlatformException {
      return _copiar(link);
    }
  }

  /// Sem partilha no telefone, fica ao menos o link copiado.
  static Future<ResultadoDaPartilha> _copiar(Uri link) async {
    try {
      await Clipboard.setData(ClipboardData(text: '$link'));
      return ResultadoDaPartilha.copiada;
    } on PlatformException {
      return ResultadoDaPartilha.falhou;
    }
  }
}
