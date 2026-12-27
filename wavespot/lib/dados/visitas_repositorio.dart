import 'package:drift/drift.dart';

import '../dominio/geo.dart';
import '../dominio/guardadas.dart';
import 'base_dados.dart';

class VisitasRepositorio {
  const VisitasRepositorio(this._bd);

  final BaseDados _bd;

  /// As visitas, da mais recente para a mais antiga, sempre que mudam.
  Stream<List<Visita>> observar() =>
      (_bd.select(_bd.visitas)..orderBy([
            (v) => OrderingTerm.desc(v.data),
            (v) => OrderingTerm.desc(v.id),
          ]))
          .watch()
          .map((linhas) => [for (final linha in linhas) _deLinha(linha)]);

  /// Guarda uma visita nova ou, se já tiver Id, muda a que existe.
  Future<void> guardar(Visita visita) => _bd
      .into(_bd.visitas)
      .insertOnConflictUpdate(
        VisitasCompanion.insert(
          id: Value.absentIfNull(visita.id),
          nome: visita.nome,
          placeId: visita.placeId,
          latitude: visita.coordenadas.latitude,
          longitude: visita.coordenadas.longitude,
          tipo: visita.tipo,
          data: visita.data.toIso8601String().substring(0, 10),
          nota: visita.nota,
        ),
      );

  Future<void> remover(Visita visita) =>
      (_bd.delete(_bd.visitas)..where((v) => v.id.equals(visita.id!))).go();

  static Visita _deLinha(LinhaVisita linha) => Visita(
    id: linha.id,
    nome: linha.nome,
    placeId: linha.placeId,
    coordenadas: Coordenadas(linha.latitude, linha.longitude),
    tipo: linha.tipo,
    data: DateTime.parse('${linha.data}T00:00Z'),
    nota: linha.nota,
  );
}
