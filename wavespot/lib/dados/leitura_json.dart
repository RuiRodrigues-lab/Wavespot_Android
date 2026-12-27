/// Leituras tolerantes: o que falta ou vem com outro tipo fica `null`.
library;

typedef Json = Map<String, Object?>;

Json objeto(Object? valor) =>
    valor is Map ? valor.cast<String, Object?>() : const {};

List<Object?> lista(Object? valor) => valor is List ? valor : const [];

double? decimal(Object? valor) =>
    valor is num && valor.isFinite ? valor.toDouble() : null;

int? inteiro(Object? valor) => decimal(valor)?.toInt();

String texto(Object? valor) => valor is String ? valor.trim() : '';

/// O valor [i] de uma das listas paralelas em que o Open-Meteo responde.
double? decimalEm(Json dados, String campo, int i) {
  final valores = lista(dados[campo]);
  return i < valores.length ? decimal(valores[i]) : null;
}
