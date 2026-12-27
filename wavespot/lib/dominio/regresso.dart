import 'dias.dart';

/// Decide quando o tempo e os avisos no ecrã já são velhos demais.
class VigiaDoRegresso {
  VigiaDoRegresso(this._ultima);

  static const intervalo = Duration(minutes: 30);

  DateTime _ultima;

  /// Quantos dias passaram desde a última leitura, ou `null` se ainda serve:
  /// é o mesmo dia e não passou meia hora.
  int? ver(DateTime agora) {
    final dias = diasEntre(_ultima, agora);
    final passados = dias < 0 ? 0 : dias;
    if (passados == 0 && agora.difference(_ultima) < intervalo) return null;
    _ultima = agora;
    return passados;
  }
}
