import 'package:flutter/material.dart';
import 'package:drift/drift.dart' as drift;
import '../../database/app_database.dart';
import 'stocktaking_page.dart';
import 'stocktaking_detail_page.dart';

class StocktakingListPage extends StatefulWidget {
  const StocktakingListPage({super.key});

  @override
  State<StocktakingListPage> createState() => _StocktakingListPageState();
}

class _StocktakingListPageState extends State<StocktakingListPage> {
  late final AppDatabase _db;

  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    _db = AppDatabase();
  }

  @override
  void dispose() {
    _db.close();
    super.dispose();
  }

  // ================= LOAD =================

  Future<List<StocktakingSession>> _loadSessions() {
    final d = _selectedDate;

    return (_db.select(_db.stocktakingSessions)
          ..where(
            (s) =>
                s.createdAt.year.equals(d.year) &
                s.createdAt.month.equals(d.month) &
                s.createdAt.day.equals(d.day),
          )
          ..orderBy([(s) => drift.OrderingTerm.desc(s.createdAt)]))
        .get();
  }

  Future<int> _getTotalQuantity(String sessionId) async {
    final result = await _db
        .customSelect(
          '''
    SELECT COALESCE(SUM(so_luong), 0) AS total
    FROM stocktaking_items
    WHERE session_id = ?
    ''',
          variables: [drift.Variable.withString(sessionId)],
        )
        .getSingle();

    return result.read<int>('total');
  }

  // ================= DELETE =================

  Future<void> _deleteSession(StocktakingSession s) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Xoá phiên kiểm kê'),
        content: Text(
          s.submitted
              ? 'Phiên này đã gửi.\nBạn chắc chắn muốn xoá khỏi máy?'
              : 'Bạn chắc chắn muốn xoá phiên kiểm kê này?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Huỷ'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Xoá'),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    // xoá items trước
    await (_db.delete(
      _db.stocktakingItems,
    )..where((i) => i.sessionId.equals(s.id))).go();

    // xoá session
    await (_db.delete(
      _db.stocktakingSessions,
    )..where((x) => x.id.equals(s.id))).go();

    if (!mounted) return;
    setState(() {});
  }

  // ================= DATE PICK =================

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  // ================= UI =================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Phiên kiểm kê'),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today),
            tooltip: 'Chọn ngày',
            onPressed: _pickDate,
          ),
        ],
      ),
      body: FutureBuilder<List<StocktakingSession>>(
        future: _loadSessions(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final sessions = snapshot.data ?? [];

          if (sessions.isEmpty) {
            return Center(
              child: Text(
                'Không có phiên kiểm kê ngày ${_fmtDate(_selectedDate)}',
                style: const TextStyle(color: Colors.black54),
              ),
            );
          }

          return ListView.separated(
            itemCount: sessions.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (_, index) {
              final s = sessions[index];

              return ListTile(
                leading: Icon(
                  s.submitted ? Icons.check_circle : Icons.pending,
                  color: s.submitted ? Colors.green : Colors.orange,
                ),
                title: Text(
                  'Kho ${s.warehouseId} · '
                  'Tầng ${s.tang} · '
                  'Kệ ${s.ke}',
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Ngày: ${_fmtDate(s.createdAt)}'),
                    FutureBuilder<int>(
                      future: _getTotalQuantity(s.id),
                      builder: (_, snap) {
                        if (!snap.hasData) {
                          return const Text(
                            'Tổng SL: ...',
                            style: TextStyle(fontSize: 12),
                          );
                        }

                        return Text(
                          'Tổng SL: ${snap.data}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        );
                      },
                    ),
                  ],
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  tooltip: 'Xoá phiên',
                  onPressed: () => _deleteSession(s),
                ),
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => StocktakingDetailPage(sessionId: s.id),
                    ),
                  );
                  setState(() {});
                },
              );
            },
          );
        },
      ),

      // ===== ADD =====
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text('Thêm kiểm kê'),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const StocktakingPage()),
          );
          setState(() {});
        },
      ),
    );
  }

  String _fmtDate(DateTime d) {
    return '${d.day.toString().padLeft(2, '0')}/'
        '${d.month.toString().padLeft(2, '0')}/'
        '${d.year}';
  }
}
