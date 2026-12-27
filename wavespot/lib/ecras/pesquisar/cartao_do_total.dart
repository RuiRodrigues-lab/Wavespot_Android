import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../componentes/cartao.dart';
import '../../componentes/segmentado.dart';
import '../../dominio/pesquisa.dart';
import '../../estado/pesquisa.dart';
import '../../l10n/gerado/app_localizations.dart';
import '../../tema/letra.dart';
import '../../textos/praias.dart';

const _distancias = [5, 10, 20, 40, 80];

enum _Agua { todas, boa, excelente }

/// Quantas praias há, o que foi pedido e os filtros, que respondem logo.
class CartaoDoTotal extends ConsumerStatefulWidget {
  const CartaoDoTotal({super.key});

  @override
  ConsumerState<CartaoDoTotal> createState() => _CartaoDoTotalState();
}

class _CartaoDoTotalState extends ConsumerState<CartaoDoTotal> {
  bool _aberto = false;

  @override
  Widget build(BuildContext context) {
    final textos = AppLocalizations.of(context);
    final criterios = ref.watch(pesquisaProvider.select((e) => e.criterios));
    final total = ref.watch(resultadosProvider.select((r) => r.length));
    return Cartao(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                // Diz o novo total a quem ouve o ecrã, quando os filtros mudam.
                child: Semantics(
                  container: true,
                  liveRegion: true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(textos.totalPraias(total), style: Letra.titulo),
                      Text(
                        textos.resumoDosCriterios(criterios),
                        style: Letra.legenda,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Semantics(
                expanded: _aberto,
                child: OutlinedButton(
                  onPressed: () => setState(() => _aberto = !_aberto),
                  child: Text(_aberto ? textos.fechar : textos.filtrar),
                ),
              ),
            ],
          ),
          if (_aberto) ...[
            const SizedBox(height: 16),
            _Filtros(
              criterios,
              aoMudar: ref.read(pesquisaProvider.notifier).mudarCriterios,
            ),
          ],
        ],
      ),
    );
  }
}

class _Filtros extends StatelessWidget {
  const _Filtros(this.criterios, {required this.aoMudar});

  final CriteriosPesquisa criterios;
  final ValueChanged<CriteriosPesquisa> aoMudar;

  _Agua get _agua => criterios.aguaBoa
      ? _Agua.boa
      : criterios.aguaExcelente
      ? _Agua.excelente
      : _Agua.todas;

  @override
  Widget build(BuildContext context) {
    final textos = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Filtro(
          titulo: textos.tipoDePraia,
          escolha: Segmentado(
            descricao: textos.tipoDePraia,
            opcoes: [
              (FiltroTipo.todas, textos.todas),
              (FiltroTipo.mar, textos.mar),
              (FiltroTipo.fluvial, textos.fluvial),
            ],
            escolhida: criterios.tipo,
            aoEscolher: (tipo) => aoMudar(criterios.copyWith(tipo: tipo)),
          ),
        ),
        _Filtro(
          titulo: textos.qualidadeDaAgua,
          escolha: Segmentado(
            descricao: textos.qualidadeDaAgua,
            opcoes: [
              (_Agua.todas, textos.todas),
              (_Agua.boa, textos.boaOuMelhor),
              (_Agua.excelente, textos.classeExcelente),
            ],
            escolhida: _agua,
            aoEscolher: (agua) => aoMudar(
              criterios.copyWith(
                aguaBoa: agua == _Agua.boa,
                aguaExcelente: agua == _Agua.excelente,
              ),
            ),
          ),
        ),
        _Filtro(
          titulo: textos.distanciaMaximaEmKm,
          escolha: Segmentado(
            descricao: textos.distanciaMaximaEmKm,
            opcoes: [for (final km in _distancias) (km, '$km')],
            escolhida: criterios.raioKm,
            aoEscolher: (km) => aoMudar(criterios.copyWith(raioKm: km)),
          ),
        ),
        MergeSemantics(
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(textos.soPraiasTranquilas, style: Letra.corpoForte),
                    Text(
                      textos.boaAguaBoaAvaliacaoEPoucosVotosNo,
                      style: Letra.nota,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Switch(
                value: criterios.soTranquilas,
                onChanged: (ligado) =>
                    aoMudar(criterios.copyWith(soTranquilas: ligado)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Filtro extends StatelessWidget {
  const _Filtro({required this.titulo, required this.escolha});

  final String titulo;
  final Widget escolha;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ExcludeSemantics(child: Text(titulo, style: Letra.legenda)),
        const SizedBox(height: 4),
        escolha,
      ],
    ),
  );
}
