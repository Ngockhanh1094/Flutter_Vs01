import 'package:drift/drift.dart';

class StocktakingItems extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get sessionId => text()();

  TextColumn get maHang => text()();

  TextColumn get tenHang => text()();

  IntColumn get soLuong => integer()();
}
