/// Um dia do calendário, sem horas nem fuso: meia-noite em UTC.
///
/// Contar dias entre valores destes nunca falha por causa da mudança da hora,
/// ao contrário de dividir por 24 horas na hora local.
DateTime diaDe(DateTime quando) =>
    DateTime.utc(quando.year, quando.month, quando.day);

/// Dias do calendário de [inicio] até [fim]. Negativo se [fim] for antes.
int diasEntre(DateTime inicio, DateTime fim) =>
    diaDe(fim).difference(diaDe(inicio)).inDays;

/// O dia [dias] depois de [dia].
DateTime somarDias(DateTime dia, int dias) =>
    DateTime.utc(dia.year, dia.month, dia.day + dias);
