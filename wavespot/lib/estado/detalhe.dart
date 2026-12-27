import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../dados/praias_repositorio.dart';
import '../dominio/avisos_ipma.dart';
import '../dominio/condicoes_praia.dart';
import '../dominio/geo.dart';
import '../dominio/link_praia.dart';
import '../dominio/praia.dart';
import 'catalogo.dart';
import 'dependencias.dart';
import 'hoje.dart';

/// O que os serviços precisam de saber sobre uma praia.
typedef SitioDaPraia = ({Coordenadas coordenadas, bool mar});

SitioDaPraia sitioDe(Praia praia) =>
    (coordenadas: praia.coordenadas, mar: praia.mar);

/// O tempo e o mar. Volta a ser pedido quando muda o dia.
final condicoesProvider = FutureProvider.autoDispose
    .family<CondicoesPraia, SitioDaPraia>((ref, sitio) {
      ref.watch(hojeProvider);
      return ref
          .watch(tempoRepositorioProvider)
          .daPraia(sitio.coordenadas, mar: sitio.mar);
    });

/// Os avisos do IPMA. Não esperam pelo tempo, nem o tempo por eles.
final avisosProvider = FutureProvider.autoDispose
    .family<AvisosDaPraia, SitioDaPraia>((ref, sitio) {
      ref.watch(hojeProvider);
      return ref
          .watch(avisosRepositorioProvider)
          .daPraia(sitio.coordenadas, mar: sitio.mar);
    });

typedef PraiaProcurada = ({Praia? praia, bool semRede});

/// A praia de um link. Se não estiver na lista do telefone, procura antes uma
/// lista mais recente.
///
/// Com a lista já lida responde logo, para o detalhe abrir sem espera. Não
/// observa a lista: atualizá-la não troca a praia que se está a ver.
final praiaDoLinkProvider = FutureProvider.autoDispose
    .family<PraiaProcurada, LinkPraia>((ref, link) {
      final catalogo = ref.read(catalogoProvider).value;
      final praia = catalogo == null ? null : link.praiaEm(catalogo);
      return praia != null
          ? (praia: praia, semRede: false)
          : _procurarPraia(ref, link);
    });

Future<PraiaProcurada> _procurarPraia(Ref ref, LinkPraia link) async {
  final praia = link.praiaEm(await ref.read(catalogoProvider.future));
  if (praia != null || !ref.mounted) return (praia: praia, semRede: false);
  final resultado = await ref.read(catalogoProvider.notifier).atualizar();
  return (
    praia: ref.mounted
        ? link.praiaEm(await ref.read(catalogoProvider.future))
        : null,
    semRede: resultado == ResultadoDaAtualizacao.falhou,
  );
}
