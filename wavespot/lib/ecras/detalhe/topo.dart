import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../componentes/acoes.dart';
import '../../componentes/caixas.dart';
import '../../componentes/cartao.dart';
import '../../componentes/fotografia.dart';
import '../../dominio/praia.dart';
import '../../estado/catalogo.dart';
import '../../estado/guardadas.dart';
import '../../l10n/gerado/app_localizations.dart';
import '../../tema/letra.dart';
import '../../tema/tema.dart';
import '../../textos/comuns.dart';
import '../../textos/praias.dart';

/// Fotografia, nome e etiquetas.
class TopoDaPraia extends ConsumerWidget {
  const TopoDaPraia(this.praia, {super.key});

  final Praia praia;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textos = AppLocalizations.of(context);
    final tranquila = ref.watch(
      catalogoProvider.select((c) => c.value?.ehTranquila(praia) ?? false),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipRRect(
          borderRadius: Cantos.imagem,
          child: SizedBox(height: 200, child: Fotografia(praia.tipo)),
        ),
        const SizedBox(height: 16),
        Semantics(
          header: true,
          child: Text(praia.nome, style: Letra.nomeDaPraia),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            Etiqueta(textos.tipo(praia.tipo)),
            if (tranquila) Etiqueta.boa(textos.praiaTranquila),
            if (ref.watch(visitaProvider(praia)) != null)
              Etiqueta.visita(textos.jaVisitada),
          ],
        ),
      ],
    );
  }
}

/// BeachScore, avaliação e votos, ou "–" quando não são de confiança.
class IndicadoresDaPraia extends StatelessWidget {
  const IndicadoresDaPraia(this.praia, {super.key});

  static const _semValor = '–';

  final Praia praia;

  @override
  Widget build(BuildContext context) {
    final textos = AppLocalizations.of(context);
    final certos = !praia.porConfirmar;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (indice, (valor, legenda)) in [
            (
              certos ? textos.beachScore(praia.beachScore) : _semValor,
              'BeachScore',
            ),
            (
              certos && praia.votos > 0
                  ? textos.avaliacaoDoGoogle(praia.rating)
                  : _semValor,
              textos.avaliacao,
            ),
            (certos ? '${praia.votos}' : _semValor, textos.votosNoGoogle),
          ].indexed) ...[
            if (indice > 0) const SizedBox(width: 8),
            Expanded(
              child: MergeSemantics(
                child: Cartao(
                  margemInterior: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 12,
                  ),
                  child: Column(
                    children: [
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(valor, style: Letra.indicador),
                      ),
                      Text(
                        legenda,
                        textAlign: TextAlign.center,
                        style: Letra.nota,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Navegar e partilhar, e o aviso de que a avaliação pode ser de outra praia.
class AcoesDaPraia extends ConsumerWidget {
  const AcoesDaPraia(this.praia, {super.key});

  final Praia praia;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textos = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: FilledButton(
                onPressed: () =>
                    Acoes(context, ref).navegarAte(praia.coordenadas),
                child: Text(
                  textos.navegarAteAPraia,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Builder(
              builder: (botao) => OutlinedButton(
                onPressed: () => Acoes(
                  context,
                  ref,
                ).partilharPraia(praia, origem: sitioNoEcra(botao)),
                child: Text(textos.partilhar),
              ),
            ),
          ],
        ),
        if (praia.porConfirmar) ...[
          const SizedBox(height: 8),
          CaixaDeAviso(textos.avaliacaoPorConfirmarEstaPraiaTemOMesmo),
        ],
      ],
    );
  }
}
