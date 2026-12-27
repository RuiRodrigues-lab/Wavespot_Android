import '../dominio/ondas.dart';
import '../l10n/gerado/app_localizations.dart';
import 'comuns.dart';

/// Frases sobre as ondas, na língua da app.
extension OndasEmTexto on AppLocalizations {
  /// "Ondas de 0,2 a 0,3 m, de oeste".
  String resumoDasOndas(OndasDoDia dia) => ondasDe(
    '${_entre(numero(dia.alturaMinima, 1), numero(dia.alturaMaxima, 1))} m',
    rumoPorExtenso(dia.rumoMaisFrequente.name),
  );

  /// "Período de 5 a 9 s · vento fraco das 8h às 13h".
  String detalheDasOndas(OndasDoDia dia) => periodoDasOndas(
    '${_entre(numero(dia.periodoMinimo), numero(dia.periodoMaximo))} s',
    _ventoDoDia(dia),
  );

  String forcaDoVento(ForcaDoVento forca) => switch (forca) {
    ForcaDoVento.fraco => fraco,
    ForcaDoVento.moderado => moderado,
    ForcaDoVento.forte => forte,
  };

  /// A hora inteira numa frase, para quem ouve o ecrã.
  String ondaPorExtenso(HoraDeOndas hora) => descricaoDaOnda(
    horaCurta('${hora.hora}'),
    altura(hora.altura),
    numero(hora.periodo),
    rumoPorExtenso(hora.rumo.name),
    '${ventoComForca(hora.forca.name)}, ${velocidade(hora.vento)}',
  );

  /// Compara os textos e não os valores: "0,3 a 0,3" não diz nada.
  String _entre(String menor, String maior) =>
      menor == maior ? cercaDeValor(maior) : entreValores(menor, maior);

  String _ventoDoDia(OndasDoDia dia) {
    if (dia.ventoSempreFraco) return ventoSempreFraco;
    final calmo = dia.periodoDeVentoFraco;
    return calmo == null
        ? semHorasDeVentoFraco
        : ventoFracoEntre(entreHoras('${calmo.inicio}', '${calmo.fim}'));
  }
}
