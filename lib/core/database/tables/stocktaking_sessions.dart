import 'package:drift/drift.dart';

class StocktakingSessions extends Table {
  TextColumn get id => text()();

  IntColumn get warehouseId => integer()();

  TextColumn get tang => text()();

  TextColumn get ke => text()();

  DateTimeColumn get createdAt => dateTime()();

  BoolColumn get submitted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}
