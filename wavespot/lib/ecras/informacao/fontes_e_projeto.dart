import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../componentes/acoes.dart';
import '../../componentes/linhas.dart';
import '../../componentes/mapa/fundo_do_mapa.dart';
import '../../l10n/gerado/app_localizations.dart';
import '../../servicos/outras_apps.dart';
import '../../tema/cores.dart';
import '../../tema/letra.dart';

final _siteDoIpma = Uri.parse('https://www.ipma.pt/');

/// De onde vem cada dado, e o que sai do telefone.
class FontesDosDados extends StatelessWidget {
  const FontesDosDados({super.key});

  @override
  Widget build(BuildContext context) {
    final textos = AppLocalizations.of(context);
    return CartaoDeLinhas(
      titulo: textos.fontesDosDados,
      linhas: [
        LinhaDeDados(
          textos.praiasQualidadeDaAguaEBeachscore,
          textos.dadosDoProjeto,
        ),
        LinhaDeDados(textos.avaliacoesEVotos, 'Google'),
        _Fonte(
          textos.tempoOndasMaresELocalidades,
          'Open-Meteo.com',
          siteDoOpenMeteo,
        ),
        _Fonte(textos.avisosMeteorologicos, 'IPMA', _siteDoIpma),
        _Fonte(textos.mapa, 'OpenStreetMap', direitosDoOpenStreetMap),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Text(
            textos.oOpenMeteoRecebeAsCoordenadasDasPraias,
            style: Letra.nota,
          ),
        ),
      ],
    );
  }
}

class _Fonte extends ConsumerWidget {
  const _Fonte(this.dados, this.nome, this.endereco);

  final String dados;
  final String nome;
  final Uri endereco;

  @override
  Widget build(BuildContext context, WidgetRef ref) => MergeSemantics(
    child: Semantics(
      link: true,
      child: InkWell(
        onTap: () => Acoes(context, ref).abrir(endereco),
        child: LinhaDeDados(dados, nome, cor: Cores.primaria),
      ),
    ),
  );
}

/// Os créditos do trabalho académico.
class SobreOProjeto extends StatelessWidget {
  const SobreOProjeto({super.key});

  @override
  Widget build(BuildContext context) {
    final textos = AppLocalizations.of(context);
    return CartaoDeLinhas(
      linhas: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TituloDeCartao(textos.projectoDeGeoanalitica),
              const SizedBox(height: 4),
              Text(
                textos.aplicacaoMobileDeApoioAoTurismoBalnearSustentavel,
                style: Letra.corpo,
              ),
            ],
          ),
        ),
        LinhaDeDados(textos.anoLetivo, '2025/2026'),
        LinhaDeDados(textos.docente, 'Pedro Sales'),
        LinhaDeDados(textos.discente, 'Rui Rodrigues'),
      ],
    );
  }
}
