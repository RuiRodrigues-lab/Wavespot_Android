import '../dominio/avisos_ipma.dart';
import '../dominio/dias.dart';
import '../l10n/gerado/app_localizations.dart';
import 'comuns.dart';

/// Passa um instante em UTC para a hora do telefone.
DateTime horaDoTelefone(DateTime instante) => instante.toLocal();

/// Frases sobre os avisos do IPMA, na língua da app.
extension AvisosEmTexto on AppLocalizations {
  /// "distrito de Faro".
  String zona(Distrito distrito) => this.distrito(distrito.name);

  String tituloDoAviso(AvisoIpma aviso) => avisoTitulo(
    aviso.nivel.name,
    // Um tipo novo do IPMA aparece com o nome que ele lhe der.
    switch (aviso.tipo) {
      final tipo? => tipoDeAviso(tipo.name),
      null => aviso.nomeDoTipo.toLowerCase(),
    },
  );

  /// "Em vigor até amanhã, às 06:00". As horas são as do telefone.
  String quandoEOAviso(
    AvisoIpma aviso,
    DateTime agora, {
    DateTime Function(DateTime) paraLocal = horaDoTelefone,
  }) {
    final hoje = paraLocal(agora);
    final inicio = paraLocal(aviso.inicio);
    final fim = paraLocal(aviso.fim);
    if (!aviso.inicio.isAfter(agora)) {
      return avisoEmVigor(
        _dia(fim, hoje),
        doisDigitos(fim.hour),
        doisDigitos(fim.minute),
      );
    }
    if (diaDe(inicio) == diaDe(fim)) {
      return avisoNoMesmoDia(
        maiuscula(_dia(inicio, hoje)),
        _hora(inicio),
        _hora(fim),
      );
    }
    return avisoEntreDias(
      _dia(inicio, hoje),
      doisDigitos(inicio.hour),
      doisDigitos(inicio.minute),
      _dia(fim, hoje),
      doisDigitos(fim.hour),
      doisDigitos(fim.minute),
    );
  }

  /// O texto livre do IPMA só existe em português: nas outras línguas diz-se.
  String textoDoAviso(AvisoIpma aviso) =>
      aviso.texto.isEmpty ? '' : textoDoIpma(aviso.texto);

  /// "3 avisos", "Nenhum" ou "Não foi possível ver". Vazio fora do continente.
  String contarAvisos(AvisosDaPraia avisos) {
    if (avisos.distrito == null) return '';
    return avisos.avisos.isEmpty && avisos.semResposta
        ? avisosNaoVistos
        : resumoDosAvisos(avisos.avisos.length);
  }

  String _hora(DateTime quando) =>
      '${doisDigitos(quando.hour)}:${doisDigitos(quando.minute)}';

  String _dia(DateTime quando, DateTime hojeNoTelefone) =>
      switch (diasEntre(hojeNoTelefone, quando)) {
        0 => hoje,
        1 => amanha,
        _ => avisoDiaComData(indiceDaSemana(quando), diaEMes(quando)),
      };
}
