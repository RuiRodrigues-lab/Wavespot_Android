import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../dominio/praia.dart';

part 'base_dados.g.dart';

/// A lista de praias. É trocada inteira a cada atualização.
@DataClassName('LinhaPraia')
class Praias extends Table {
  IntColumn get id => integer()();
  TextColumn get nome => text()();
  RealColumn get latitude => real()();
  RealColumn get longitude => real()();
  TextColumn get tipo => textEnum<TipoPraia>()();
  TextColumn get classeDeQualidade => text()();
  RealColumn get rating => real()();
  IntColumn get votos => integer()();
  TextColumn get placeId => text()();
  RealColumn get beachScore => real()();
  BoolColumn get porConfirmar => boolean()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Versão da lista guardada. Tem sempre uma só linha, gravada na mesma
/// transação que as praias.
@DataClassName('LinhaEstado')
class EstadoDaLista extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  TextColumn get versaoIncluida => text().nullable()();
  TextColumn get versaoRemota => text().nullable()();
  DateTimeColumn get verificadaEm => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Não guarda o Id da praia, que muda com a lista.
@DataClassName('LinhaFavorita')
class Favoritas extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nome => text()();
  RealColumn get latitude => real()();
  RealColumn get longitude => real()();
  TextColumn get tipo => textEnum<TipoPraia>()();
  RealColumn get rating => real()();
  IntColumn get votos => integer()();
  RealColumn get beachScore => real()();
}

@DataClassName('LinhaVisita')
class Visitas extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nome => text()();
  TextColumn get placeId => text()();
  RealColumn get latitude => real()();
  RealColumn get longitude => real()();
  TextColumn get tipo => textEnum<TipoPraia>()();

  /// Só o dia, como `2026-12-27`: assim não muda com o fuso do telefone.
  TextColumn get data => text().withLength(min: 10, max: 10)();
  TextColumn get nota => text().withLength(max: 500)();
}

@DriftDatabase(tables: [Praias, EstadoDaLista, Favoritas, Visitas])
class BaseDados extends _$BaseDados {
  BaseDados([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'wavespot'));

  @override
  int get schemaVersion => 1;
}
