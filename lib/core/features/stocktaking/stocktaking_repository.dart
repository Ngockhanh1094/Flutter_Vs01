import '../../database/app_database.dart';
import 'package:drift/drift.dart';

class StocktakingRepository {
  final AppDatabase db;

  StocktakingRepository(this.db);

  // ===== SESSION =====

  Future<void> createSession({
    required String id,
    required int warehouseId,
    required String tang,
    required String ke,
  }) async {
    await db
        .into(db.stocktakingSessions)
        .insert(
          StocktakingSessionsCompanion.insert(
            id: id,
            warehouseId: warehouseId,
            tang: tang,
            ke: ke,
            createdAt: DateTime.now(),
          ),
        );
  }

  Future<List<StocktakingSession>> getAllSessions() {
    return db.select(db.stocktakingSessions).get();
  }

  Future<bool> hasDuplicateSession({
    required int warehouseId,
    required String tang,
    required String ke,
  }) async {
    final today = DateTime.now();

    final query = db.select(db.stocktakingSessions)
      ..where(
        (s) =>
            s.warehouseId.equals(warehouseId) &
            s.tang.equals(tang) &
            s.ke.equals(ke) &
            s.submitted.equals(false) &
            s.createdAt.year.equals(today.year) &
            s.createdAt.month.equals(today.month) &
            s.createdAt.day.equals(today.day),
      );

    return (await query.get()).isNotEmpty;
  }

  // ===== ITEMS =====

  Future<void> saveItems(
    String sessionId,
    List<StocktakingItemsCompanion> items,
  ) async {
    await db.batch((batch) {
      batch.insertAll(db.stocktakingItems, items);
    });
  }

  Future<List<StocktakingItem>> getItems(String sessionId) {
    return (db.select(
      db.stocktakingItems,
    )..where((i) => i.sessionId.equals(sessionId))).get();
  }

  Future<void> markSubmitted(String sessionId) async {
    await (db.update(db.stocktakingSessions)
          ..where((s) => s.id.equals(sessionId)))
        .write(const StocktakingSessionsCompanion(submitted: Value(true)));
  }
}
