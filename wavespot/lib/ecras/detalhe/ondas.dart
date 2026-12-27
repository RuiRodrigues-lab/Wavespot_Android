import 'package:material_ui/material_ui.dart';

import '../../componentes/cartao.dart';
import '../../componentes/linhas.dart';
import '../../dominio/condicoes_praia.dart';
import '../../dominio/ondas.dart';
import '../../l10n/gerado/app_localizations.dart';
import '../../tema/cores.dart';
import '../../tema/letra.dart';
import '../../textos/comuns.dart';
import '../../textos/ondas.dart';
import 'horas.dart';

/// As ondas de hoje e de amanhã, hora a hora. Só nas praias de mar com dados.
class CartaoDasOndas extends StatefulWidget {
  const CartaoDasOndas(this.condicoes, {super.key});

  final CondicoesPraia condicoes;

  @override
  State<CartaoDasOndas> createState() => _CartaoDasOndasState();
}

class _CartaoDasOndasState extends State<CartaoDasOndas> {
  bool _amanha = false;

  @override
  Widget build(BuildContext context) {
    final hoje = widget.condicoes.ondasDeHoje;
    final amanha = widget.condicoes.ondasDeAmanha;
    final verAmanha = hoje == null || (_amanha && amanha != null);
    final ondas = verAmanha ? amanha : hoje;
    if (ondas == null) return const SizedBox.shrink();
    final textos = AppLocalizations.of(context);
    final resumo = textos.resumoDasOndas(ondas);
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Cartao(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TituloDeCartao(textos.ondasParaSurf),
            if (hoje != null && amanha != null)
              EscolhaDoDia(
                descricao: textos.ondasParaSurf,
                amanha: verAmanha,
                aoEscolher: (amanha) => setState(() => _amanha = amanha),
              ),
            const SizedBox(height: 12),
            Text(
              '${verAmanha ? textos.amanhaTitulo : textos.hojeTitulo}'
              ' · $resumo',
              style: Letra.titulo.copyWith(fontSize: 15),
            ),
            Text(textos.detalheDasOndas(ondas), style: Letra.legenda),
            const SizedBox(height: 12),
            FilaDeHoras(
              key: ValueKey((widget.condicoes, verAmanha)),
              descricao: textos.ondasHoraAHora,
              largura: 66,
              horas: [
                for (final hora in ondas.horas)
                  HoraNaFila(
                    descricao: textos.ondaPorExtenso(hora),
                    linhas: [
                      (textos.horaCurta('${hora.hora}'), Letra.legenda),
                      (
                        textos.altura(hora.altura),
                        Letra.titulo.copyWith(fontSize: 15),
                      ),
                      ('${textos.numero(hora.periodo)} s', Letra.nota),
                      (textos.rumoSigla(hora.rumo.name), Letra.nota),
                      (textos.forcaDoVento(hora.forca), _letraDoVento(hora)),
                    ],
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(textos.emCadaHoraAlturaDasOndasPeriodoDe, style: Letra.nota),
          ],
        ),
      ),
    );
  }

  static TextStyle _letraDoVento(HoraDeOndas hora) => switch (hora.forca) {
    ForcaDoVento.fraco => Letra.nota.copyWith(
      color: Cores.bomTexto,
      fontWeight: FontWeight.w700,
    ),
    ForcaDoVento.moderado => Letra.nota,
    ForcaDoVento.forte => Letra.nota.copyWith(color: Cores.ventoForte),
  };
}
