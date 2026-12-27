import 'package:material_ui/material_ui.dart';

import '../../componentes/segmentado.dart';
import '../../l10n/gerado/app_localizations.dart';
import '../../tema/cores.dart';
import '../../tema/tema.dart';

/// Uma hora na fila: linhas curtas por cima umas das outras.
@immutable
class HoraNaFila {
  const HoraNaFila({
    required this.linhas,
    required this.descricao,
    this.realcada = false,
  });

  final List<(String, TextStyle)> linhas;

  /// A hora inteira numa frase, que é o que se ouve.
  final String descricao;
  final bool realcada;
}

/// As horas lado a lado. Abre já deslizada até [primeira].
class FilaDeHoras extends StatefulWidget {
  const FilaDeHoras({
    required this.horas,
    required this.largura,
    required this.descricao,
    this.primeira = 0,
    super.key,
  });

  final List<HoraNaFila> horas;
  final double largura;
  final String descricao;
  final int primeira;

  @override
  State<FilaDeHoras> createState() => _FilaDeHorasState();
}

class _FilaDeHorasState extends State<FilaDeHoras> {
  static const _espaco = 6.0;

  final _deslize = ScrollController();

  /// As colunas crescem com a letra, para nada ficar cortado.
  double get _largura => MediaQuery.textScalerOf(context).scale(widget.largura);

  @override
  void initState() {
    super.initState();
    if (widget.primeira > 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || !_deslize.hasClients) return;
        final destino = widget.primeira * (_largura + _espaco);
        _deslize.jumpTo(destino.clamp(0, _deslize.position.maxScrollExtent));
      });
    }
  }

  @override
  void dispose() {
    _deslize.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    explicitChildNodes: true,
    label: widget.descricao,
    child: SingleChildScrollView(
      controller: _deslize,
      scrollDirection: Axis.horizontal,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (indice, hora) in widget.horas.indexed) ...[
              if (indice > 0) const SizedBox(width: _espaco),
              Semantics(
                label: hora.descricao,
                excludeSemantics: true,
                child: Container(
                  width: _largura,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: hora.realcada ? Cores.bomFundo : null,
                    borderRadius: Cantos.pequeno,
                    border: Border.all(
                      color: hora.realcada ? Cores.bomTexto : Cores.borda,
                    ),
                  ),
                  child: Column(
                    children: [
                      for (final (texto, estilo) in hora.linhas)
                        Text(texto, textAlign: TextAlign.center, style: estilo),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    ),
  );
}

/// Hoje ou amanhã. Só aparece quando há os dois.
class EscolhaDoDia extends StatelessWidget {
  const EscolhaDoDia({
    required this.amanha,
    required this.descricao,
    required this.aoEscolher,
    super.key,
  });

  final bool amanha;
  final String descricao;
  final ValueChanged<bool> aoEscolher;

  @override
  Widget build(BuildContext context) {
    final textos = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Segmentado(
        descricao: descricao,
        opcoes: [(false, textos.hojeTitulo), (true, textos.amanhaTitulo)],
        escolhida: amanha,
        aoEscolher: aoEscolher,
      ),
    );
  }
}
