import 'package:material_ui/material_ui.dart';

import '../../dominio/pesquisa.dart';
import '../../l10n/gerado/app_localizations.dart';
import '../../tema/letra.dart';

/// As cinco caixas do formulário. Oceano e Fluvial desligam-se uma à outra.
class FiltrosDoFormulario extends StatelessWidget {
  const FiltrosDoFormulario({
    required this.criterios,
    required this.aoMudar,
    super.key,
  });

  final CriteriosPesquisa criterios;
  final ValueChanged<CriteriosPesquisa> aoMudar;

  @override
  Widget build(BuildContext context) {
    final textos = AppLocalizations.of(context);
    Widget tipo(FiltroTipo tipo, String texto) => _Caixa(
      texto: texto,
      ligada: criterios.tipo == tipo,
      aoMudar: ({required ligada}) =>
          aoMudar(criterios.copyWith(tipo: ligada ? tipo : FiltroTipo.todas)),
    );
    return Column(
      children: [
        _DuasColunas(
          tipo(FiltroTipo.mar, textos.filtroPraiaOceano),
          tipo(FiltroTipo.fluvial, textos.filtroPraiaFluvial),
        ),
        _DuasColunas(
          _Caixa(
            texto: textos.aguaExcelente,
            ligada: criterios.aguaExcelente,
            aoMudar: ({required ligada}) =>
                aoMudar(criterios.copyWith(aguaExcelente: ligada)),
          ),
          _Caixa(
            texto: textos.aguaBoa,
            ligada: criterios.aguaBoa,
            aoMudar: ({required ligada}) =>
                aoMudar(criterios.copyWith(aguaBoa: ligada)),
          ),
        ),
        _Caixa(
          texto: textos.maisTranquilas,
          legenda: textos.boaAguaBoaAvaliacaoEPoucosVotosNo,
          ligada: criterios.soTranquilas,
          aoMudar: ({required ligada}) =>
              aoMudar(criterios.copyWith(soTranquilas: ligada)),
        ),
      ],
    );
  }
}

class _DuasColunas extends StatelessWidget {
  const _DuasColunas(this.esquerda, this.direita);

  final Widget esquerda;
  final Widget direita;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(child: esquerda),
      const SizedBox(width: 8),
      Expanded(child: direita),
    ],
  );
}

/// Caixa grande com o texto por baixo. Toda a área responde ao toque.
class _Caixa extends StatelessWidget {
  const _Caixa({
    required this.texto,
    required this.ligada,
    required this.aoMudar,
    this.legenda,
  });

  final String texto;
  final String? legenda;
  final bool ligada;
  final void Function({required bool ligada}) aoMudar;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: InkWell(
      onTap: () => aoMudar(ligada: !ligada),
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
        child: Column(
          children: [
            SizedBox.square(
              dimension: 36,
              child: Transform.scale(
                scale: 1.75,
                child: Checkbox(
                  value: ligada,
                  onChanged: (_) => aoMudar(ligada: !ligada),
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  side: const BorderSide(color: Color(0xffa1a1aa), width: 0.6),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(6)),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(texto, textAlign: TextAlign.center, style: Letra.corpo),
            if (legenda case final legenda?)
              Text(legenda, textAlign: TextAlign.center, style: Letra.nota),
          ],
        ),
      ),
    ),
  );
}
