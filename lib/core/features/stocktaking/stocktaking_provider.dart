import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../database/app_database.dart';
import 'stocktaking_repository.dart';
import 'stocktaking_service.dart';

/// ================= PROVIDER =================

final stocktakingProvider =
    StateNotifierProvider<StocktakingNotifier, StocktakingSubmitState>((ref) {
      final db = AppDatabase();
      final repo = StocktakingRepository(db);
      final service = StocktakingService();

      return StocktakingNotifier(repository: repo, service: service);
    });

/// ================= STATE =================

class StocktakingSubmitState {
  final bool submitting;
  final String? error;

  const StocktakingSubmitState({this.submitting = false, this.error});

  StocktakingSubmitState copyWith({bool? submitting, String? error}) {
    return StocktakingSubmitState(
      submitting: submitting ?? this.submitting,
      error: error,
    );
  }
}

/// ================= NOTIFIER =================

class StocktakingNotifier extends StateNotifier<StocktakingSubmitState> {
  final StocktakingRepository repository;
  final StocktakingService service;

  StocktakingNotifier({required this.repository, required this.service})
    : super(const StocktakingSubmitState());

  // ================= SUBMIT 1 SESSION =================

  Future<bool> submitSession(String sessionId) async {
    state = state.copyWith(submitting: true, error: null);

    try {
      // 1️⃣ load session
      final sessions = await repository.getAllSessions();
      final session = sessions.firstWhere((e) => e.id == sessionId);

      // 2️⃣ load items
      final items = await repository.getItems(sessionId);
      if (items.isEmpty) {
        throw Exception('Phiên kiểm kê không có mã nào để gửi');
      }

      // 3️⃣ call API
      await service.bulkInsert(session: session, items: items);

      // 4️⃣ mark submitted
      await repository.markSubmitted(sessionId);

      state = state.copyWith(submitting: false);
      return true;
    } catch (e) {
      state = state.copyWith(submitting: false, error: e.toString());
      return false;
    }
  }
}
