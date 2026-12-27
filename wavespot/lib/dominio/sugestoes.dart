import 'package:collection/collection.dart';
import 'package:meta/meta.dart';

import 'ceu.dart';
import 'numeros.dart';
import 'pesquisa.dart';
import 'praia.dart';
import 'previsao.dart';

/// As sugestões só aparecem com mais resultados do que isto.
const resultadosParaSugerir = 3;

/// Dias que se podem escolher, a contar com hoje.
const diasDeSugestoes = 7;

const _candidatas = 12;
const _sugestoes = 3;

/// Uma praia que pode ser sugerida, com a nota que não depende do tempo.
@immutable
class Candidata {
  const Candidata(this.encontrada, this.nota);

  final PraiaEncontrada encontrada;
  final double nota;
}

@immutable
class Sugestao {
  const Sugestao({required this.encontrada, required this.tempo});

  final PraiaEncontrada encontrada;
  final CondicoesTempo tempo;
}

/// As 12 melhores pelo BeachScore (40) e pela distância (20), só com o que está
/// no telefone. Ficam de fora as por confirmar e as de água Má.
List<Candidata> escolherCandidatas(
  List<PraiaEncontrada> resultados,
  int raioKm,
) {
  final candidatas = [
    for (final encontrada in resultados)
      if (_podeSerSugerida(encontrada.praia))
        Candidata(
          encontrada,
          40 * limitar(encontrada.praia.beachScore / 10) +
              20 * (1 - limitar(encontrada.distanciaKm / raioKm)),
        ),
  ];
  mergeSort(candidatas, compare: (a, b) => b.nota.compareTo(a.nota));
  return candidatas.take(_candidatas).toList();
}

bool _podeSerSugerida(Praia praia) =>
    !praia.porConfirmar &&
    praia.classe != ClasseAgua.ma &&
    praia.beachScore > 0;

/// As 3 melhores, somando o vento (20) e o tempo (20) de cada candidata.
///
/// Até 10 km/h o vento não incomoda e a partir de 40 não soma nada.
List<Sugestao> escolherSugestoes(
  List<Candidata> candidatas,
  List<CondicoesTempo> tempos,
) {
  if (candidatas.length != tempos.length) {
    throw ArgumentError.value(tempos.length, 'tempos', 'um por candidata');
  }
  final comNota = [
    for (final (i, candidata) in candidatas.indexed)
      (
        sugestao: Sugestao(encontrada: candidata.encontrada, tempo: tempos[i]),
        nota:
            candidata.nota +
            20 * (1 - limitar((tempos[i].vento - 10) / 30)) +
            20 * (tempos[i].ceu?.nota ?? EstadoCeu.notaDesconhecido),
      ),
  ];
  mergeSort(comNota, compare: (a, b) => b.nota.compareTo(a.nota));
  return [for (final linha in comNota.take(_sugestoes)) linha.sugestao];
}
