import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../componentes/acoes.dart';
import '../../componentes/linhas.dart';
import '../../dominio/avisos_ipma.dart';
import '../../dominio/praia.dart';
import '../../estado/dependencias.dart';
import '../../estado/detalhe.dart';
import '../../l10n/gerado/app_localizations.dart';
import '../../tema/cores.dart';
import '../../tema/letra.dart';
import '../../tema/tema.dart';
import '../../textos/avisos.dart';

/// Os avisos do IPMA para a zona da praia. Sem avisos não ocupa espaço.
class AvisosDoIpma extends ConsumerWidget {
  const AvisosDoIpma(this.praia, {super.key});

  final Praia praia;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lidos = ref.watch(avisosProvider(sitioDe(praia))).value;
    final distrito = lidos?.distrito;
    if (lidos == null || lidos.avisos.isEmpty) return const SizedBox.shrink();
    final textos = AppLocalizations.of(context);
    final agora = ref.watch(relogioProvider)();
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Semantics(
        container: true,
        explicitChildNodes: true,
        label: textos.avisosDoIpma,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (indice, aviso) in lidos.avisos.indexed) ...[
              if (indice > 0) const SizedBox(height: 8),
              _Aviso(aviso, agora: agora),
            ],
            Ligacao(
              [
                textos.fonteIpma,
                if (distrito != null) textos.zona(distrito),
              ].join(', '),
              aoTocar: () => Acoes(
                context,
                ref,
              ).abrir(Uri.parse(textos.enderecoDosAvisos)),
            ),
          ],
        ),
      ),
    );
  }
}

class _Aviso extends StatelessWidget {
  const _Aviso(this.aviso, {required this.agora});

  final AvisoIpma aviso;
  final DateTime agora;

  @override
  Widget build(BuildContext context) {
    final textos = AppLocalizations.of(context);
    final cores = switch (aviso.nivel) {
      NivelAviso.amarelo => ipmaAmarelo,
      NivelAviso.laranja => ipmaLaranja,
      NivelAviso.vermelho => ipmaVermelho,
    };
    final texto = textos.textoDoAviso(aviso);
    return MergeSemantics(
      child: ClipRRect(
        borderRadius: Cantos.cartao,
        child: Container(
          padding: const EdgeInsets.fromLTRB(margem, 12, margem, 12),
          decoration: BoxDecoration(
            color: cores.fundo,
            border: Border(left: BorderSide(color: cores.barra, width: 6)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                textos.tituloDoAviso(aviso),
                style: Letra.titulo.copyWith(color: cores.texto),
              ),
              const SizedBox(height: 2),
              Text(
                textos.quandoEOAviso(aviso, agora),
                style: Letra.corpo.copyWith(color: cores.texto),
              ),
              if (texto.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(texto, style: Letra.legenda.copyWith(color: cores.texto)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
