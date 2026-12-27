import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../configuracao.dart';
import '../dominio/geo.dart';
import '../dominio/link_praia.dart';
import '../dominio/praia.dart';
import '../estado/dependencias.dart';
import '../estado/mensagens.dart';
import '../l10n/gerado/app_localizations.dart';
import '../servicos/outras_apps.dart';
import '../servicos/partilha.dart';

/// O que se pode fazer com uma praia em mais de um ecrã, já com a mensagem que
/// diz como correu.
///
/// Guarda à partida o que vai precisar, porque o ecrã pode fechar-se antes de a
/// ação acabar.
class Acoes {
  Acoes(BuildContext context, this._ref)
    : _textos = AppLocalizations.of(context),
      _mensagens = _ref.read(mensagemProvider.notifier);

  final WidgetRef _ref;
  final AppLocalizations _textos;
  final MensagemNotifier _mensagens;

  Future<void> mudarFavorita(Praia praia) async {
    try {
      final ficou = await _ref
          .read(favoritasRepositorioProvider)
          .alternar(praia);
      _mensagens.mostrar(
        ficou
            ? _textos.praiaAdicionadaAosFavoritos
            : _textos.praiaRemovidaDosFavoritos,
        TipoDeMensagem.sucesso,
      );
    } on Exception {
      _mensagens.mostrar(
        _textos.naoFoiPossivelGuardarAAlteracaoTenteDe,
        TipoDeMensagem.erro,
      );
    }
  }

  Future<void> navegarAte(Coordenadas ponto) =>
      abrir(enderecoNoGoogleMaps(ponto));

  Future<void> abrir(Uri endereco) async {
    if (!await _ref.read(outrasAppsProvider).abrir(endereco)) {
      _mensagens.mostrar(
        _textos.naoFoiPossivelAbrirOutraApp,
        TipoDeMensagem.erro,
      );
    }
  }

  Future<void> partilharPraia(Praia praia, {Rect? origem}) => partilhar(
    texto: _textos.conviteVerPraia(praia.nome),
    link: LinkPraia.dePraia(praia)
        .endereco(Uri.parse(Configuracao.baseDosLinks)),
    copiado: _textos.linkDaPraiaCopiado,
    falhou: _textos.naoFoiPossivelPartilharAPraia,
    origem: origem,
  );

  Future<void> partilhar({
    required String texto,
    required Uri link,
    required String copiado,
    required String falhou,
    Rect? origem,
  }) async {
    final resultado = await _ref
        .read(partilhaProvider)
        .partilhar(texto, link, origem: origem);
    switch (resultado) {
      case ResultadoDaPartilha.aberta:
        break;
      case ResultadoDaPartilha.copiada:
        _mensagens.mostrar(copiado, TipoDeMensagem.sucesso);
      case ResultadoDaPartilha.falhou:
        _mensagens.mostrar(falhou, TipoDeMensagem.erro);
    }
  }
}

/// Onde está no ecrã o botão que se tocou. O iPad abre a partilha a partir dele.
Rect? sitioNoEcra(BuildContext context) {
  final caixa = context.findRenderObject();
  return caixa is RenderBox && caixa.hasSize
      ? caixa.localToGlobal(Offset.zero) & caixa.size
      : null;
}
