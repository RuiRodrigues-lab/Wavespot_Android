import '../dominio/ceu.dart';
import '../dominio/mares.dart';
import '../dominio/melhor_hora.dart';
import '../dominio/numeros.dart';
import '../dominio/previsao.dart';
import '../l10n/gerado/app_localizations.dart';
import 'comuns.dart';

const _semValor = '–';

/// Frases sobre o tempo, na língua da app.
extension TempoEmTexto on AppLocalizations {
  /// "15 °C, céu limpo", ou `null` se nem a temperatura se sabe.
  String? tempoResumido(double? graus, EstadoCeu? estado) {
    if (graus == null) return null;
    final valor = temperatura(graus);
    return estado == null ? valor : '$valor, ${ceu(estado.name)}';
  }

  /// "14 °C, chuva · vento 21 km/h", para as sugestões e as favoritas.
  String tempoComVento(CondicoesTempo tempo) => tempoEVento(
    tempoResumido(tempo.temperatura, tempo.ceu)!,
    numero(tempo.vento),
  );

  /// O mesmo para a previsão de um dia inteiro.
  String maximaComVento(CondicoesTempo tempo) => tempoEVentoAte(
    maximaDe(tempoResumido(tempo.temperatura, tempo.ceu)!),
    numero(tempo.vento),
  );

  String? minimaMaxima(DiaPrevisto dia) {
    final (minima, maxima) = (dia.minima, dia.maxima);
    if (minima == null || maxima == null) return null;
    return '${numero(minima)} / ${numero(maxima)} °C';
  }

  String indiceUv(double valor) {
    final indice = arredondar(valor);
    return '$indice (${nivelUv(NivelUv.de(indice).name)})';
  }

  /// "Hoje", "Amanhã" ou "Terça, 29/12", pela posição na previsão.
  String nomeDoDiaPrevisto(int posicao, DateTime data) => switch (posicao) {
    0 => hojeTitulo,
    1 => amanhaTitulo,
    _ => '${_semanaSemArtigo(data)}, ${diaEMes(data)}',
  };

  String ventoEUv(DiaPrevisto dia) => [
    if (dia.vento case final vento?) ventoDe(velocidade(vento)),
    if (dia.uv case final uv?) 'UV ${arredondar(uv)}',
  ].join(' · ');

  String mare(Mare mare) => mareQuando(
    switch (mare.diasAteLa) {
      0 => hoje,
      1 => amanha,
      _ => diaEMes(mare.quando),
    },
    doisDigitos(mare.quando.hour),
    doisDigitos(mare.quando.minute),
  );

  /// Hora e minutos, como 07:44.
  String horaEMinutos(DateTime quando) =>
      '${doisDigitos(quando.hour)}:${doisDigitos(quando.minute)}';

  String tituloDoPeriodo(MelhorHora melhor) => melhor.jaComecou
      ? agoraAteAs('${melhor.horaDeFim}')
      : entreHoras('${melhor.horaDeInicio}', '${melhor.horaDeFim}');

  String detalheDoPeriodo(MelhorHora melhor) => resumoDoPeriodo(
    numero(melhor.temperaturaMedia),
    numero(melhor.ventoMaximo),
    numero(melhor.chuvaMaxima),
    numero(melhor.uvMaximo),
  );

  /// O que levar em conta apesar de ser a melhor hora. Vazio se não há nada.
  String avisoDoPeriodo(MelhorHora melhor) {
    final contras = [
      for (final contra in melhor.contras) contraDaPraia(contra.name),
    ];
    return [
      if (contras.isNotEmpty) mesmoAssimConteCom(_enumerar(contras)),
      if (melhor.precisaDeProtecaoSolar) protejaSeDoSol,
    ].join(' ');
  }

  String valorDaHora(double? valor) =>
      valor == null ? _semValor : numero(valor);

  /// A hora inteira numa frase, para quem ouve o ecrã.
  String horaPorExtenso(HoraPrevista hora) => descricaoDaHora(
    horaCurta('${hora.quando.hour}'),
    valorDaHora(hora.temperatura),
    valorDaHora(hora.vento),
    valorDaHora(hora.chuva),
    valorDaHora(hora.uv),
  );

  String _enumerar(List<String> partes) => partes.length < 2
      ? partes.join()
      : juntarUltimo(partes.take(partes.length - 1).join(', '), partes.last);

  /// Em espanhol o dia da semana traz artigo ("el martes"), que aqui não cabe.
  String _semanaSemArtigo(DateTime data) =>
      maiuscula(diaDaSemana(indiceDaSemana(data)).replaceFirst('el ', ''));
}
