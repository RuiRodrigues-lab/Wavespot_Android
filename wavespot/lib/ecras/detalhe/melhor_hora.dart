import 'package:material_ui/material_ui.dart';

import '../../componentes/cartao.dart';
import '../../componentes/linhas.dart';
import '../../dominio/condicoes_praia.dart';
import '../../dominio/melhor_hora.dart';
import '../../l10n/gerado/app_localizations.dart';
import '../../tema/cores.dart';
import '../../tema/letra.dart';
import '../../tema/tema.dart';
import '../../textos/tempo.dart';
import 'horas.dart';

/// As três horas seguidas com melhor tempo, e o tempo hora a hora.
class CartaoDaMelhorHora extends StatefulWidget {
  const CartaoDaMelhorHora(this.condicoes, {super.key});

  final CondicoesPraia condicoes;

  @override
  State<CartaoDaMelhorHora> createState() => _CartaoDaMelhorHoraState();
}

class _CartaoDaMelhorHoraState extends State<CartaoDaMelhorHora> {
  bool _amanha = false;

  @override
  Widget build(BuildContext context) {
    final hoje = widget.condicoes.horasDeHoje;
    final amanha = widget.condicoes.horasDeAmanha;
    // Ao fim do dia já só há amanhã.
    final verAmanha = hoje == null || (_amanha && amanha != null);
    final melhor = verAmanha ? amanha : hoje;
    if (melhor == null) return const SizedBox.shrink();
    final textos = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Cartao(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TituloDeCartao(textos.melhorHoraParaIr),
            Text(
              textos.as3HorasComMelhorTemperaturaVentoChuva,
              style: Letra.legenda,
            ),
            if (hoje != null && amanha != null)
              EscolhaDoDia(
                descricao: textos.melhorHoraParaIr,
                amanha: verAmanha,
                aoEscolher: (amanha) => setState(() => _amanha = amanha),
              ),
            const SizedBox(height: 12),
            _Periodo(melhor, amanha: verAmanha),
            const SizedBox(height: 12),
            FilaDeHoras(
              key: ValueKey((widget.condicoes, verAmanha)),
              descricao: textos.tempoHoraAHora,
              largura: 62,
              primeira: melhor.inicioDoPeriodo,
              horas: [
                for (final (indice, hora) in melhor.horas.indexed)
                  HoraNaFila(
                    descricao: textos.horaPorExtenso(hora),
                    realcada: melhor.fazParteDoPeriodo(indice),
                    linhas: [
                      (textos.horaCurta('${hora.quando.hour}'), Letra.legenda),
                      (
                        '${textos.valorDaHora(hora.temperatura)}°',
                        Letra.titulo.copyWith(fontSize: 15),
                      ),
                      ('${textos.valorDaHora(hora.vento)} km/h', Letra.nota),
                      (
                        textos.percentagem(textos.valorDaHora(hora.chuva)),
                        Letra.nota,
                      ),
                      ('UV ${textos.valorDaHora(hora.uv)}', Letra.nota),
                    ],
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              textos.emCadaHoraTemperaturaVentoProbabilidadeDeChuva,
              style: Letra.nota,
            ),
          ],
        ),
      ),
    );
  }
}

class _Periodo extends StatelessWidget {
  const _Periodo(this.melhor, {required this.amanha});

  final MelhorHora melhor;
  final bool amanha;

  @override
  Widget build(BuildContext context) {
    final textos = AppLocalizations.of(context);
    final periodo = textos.tituloDoPeriodo(melhor);
    final aviso = textos.avisoDoPeriodo(melhor);
    final verde = Letra.legenda.copyWith(color: Cores.bomTexto);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        color: Cores.bomFundo,
        borderRadius: Cantos.pequeno,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            amanha
                ? textos.amanhaDetalhe(periodo)
                : textos.hojeDetalhe(periodo),
            style: Letra.cabecalho.copyWith(
              color: Cores.bomTexto,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(textos.detalheDoPeriodo(melhor), style: verde),
          if (aviso.isNotEmpty) Text(aviso, style: verde),
        ],
      ),
    );
  }
}
