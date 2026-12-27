import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import 'dominio/link_praia.dart';
import 'dominio/praia.dart';

/// Os caminhos da app. São os mesmos dos links partilhados, por isso um link
/// abre o ecrã certo sem tradução.
abstract final class Rotas {
  static const pesquisar = '/Pesquisar';
  static const favoritos = '/Favoritos';
  static const informacao = '/Informacao';
  static const detalhe = '/DetalhePraia';

  /// Pela ordem da barra de baixo.
  static const separadores = [pesquisar, favoritos, informacao];

  /// Parâmetro de [favoritos] com a lista que alguém partilhou.
  static const lista = 'Lista';

  static const _origem = 'Origem';
  static const _daPesquisa = 'pesquisa';

  /// O detalhe de uma praia, identificada pelo nome e pelas coordenadas porque
  /// o Id muda quando a lista é atualizada.
  static Uri enderecoDoDetalhe(Praia praia, {required bool daPesquisa}) => Uri(
    path: detalhe,
    queryParameters: {
      ...LinkPraia.dePraia(praia).parametros,
      if (daPesquisa) _origem: _daPesquisa,
    },
  );

  static bool veioDaPesquisa(Uri endereco) =>
      endereco.queryParameters[_origem] == _daPesquisa;
}

extension Navegacao on BuildContext {
  /// Abre o detalhe. Com [daPesquisa], a distância é ao centro da pesquisa; se
  /// não, à última posição conhecida.
  void abrirPraia(Praia praia, {bool daPesquisa = false}) =>
      push(Rotas.enderecoDoDetalhe(praia, daPesquisa: daPesquisa).toString());

  void voltarOuPesquisar() => canPop() ? pop() : go(Rotas.pesquisar);
}
