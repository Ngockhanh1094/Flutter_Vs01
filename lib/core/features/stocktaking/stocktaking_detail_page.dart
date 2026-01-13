import 'package:drift/drift.dart' as drift;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../database/app_database.dart';
import 'stocktaking_provider.dart';

class StocktakingDetailPage extends ConsumerStatefulWidget {
  final String sessionId;

  const StocktakingDetailPage({super.key, required this.sessionId});

  @override
  ConsumerState<StocktakingDetailPage> createState() =>
      _StocktakingDetailPageState();
}

class _StocktakingDetailPageState extends ConsumerState<StocktakingDetailPage> {
  late final AppDatabase _db;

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

  Future<StocktakingSession> _loadSession() async {
    return (_db.select(
      _db.stocktakingSessions,
    )..where((s) => s.id.equals(widget.sessionId))).getSingle();
  }

  Future<List<StocktakingItem>> _loadItems() async {
    return (_db.select(
      _db.stocktakingItems,
    )..where((i) => i.sessionId.equals(widget.sessionId))).get();
  }

  // ================= UPDATE QTY =================

  Future<void> _updateQty(StocktakingItem item, int newQty) async {
    if (newQty <= 0) return;

    await (_db.update(_db.stocktakingItems)..where((i) => i.id.equals(item.id)))
        .write(StocktakingItemsCompanion(soLuong: drift.Value(newQty)));

    setState(() {});
  }

  // ================= DELETE ITEM =================

  Future<void> _deleteItem(StocktakingItem item, bool submitted) async {
    if (submitted) return;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Xoá hàng hoá'),
        content: Text(
          'Bạn có chắc muốn xoá:\n'
          '${item.tenHang}\n'
          '(${item.maHang}) ?',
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

    await (_db.delete(
      _db.stocktakingItems,
    )..where((i) => i.id.equals(item.id))).go();

    if (!mounted) return;
    setState(() {});
  }

  // ================= UI =================

  @override
  Widget build(BuildContext context) {
    final submitState = ref.watch(stocktakingProvider);
    final notifier = ref.read(stocktakingProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Chi tiết kiểm kê')),
      body: FutureBuilder<StocktakingSession>(
        future: _loadSession(),
        builder: (context, sessionSnap) {
          if (!sessionSnap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final session = sessionSnap.data!;

          return Column(
            children: [
              // ===== HEADER =====
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                color: Theme.of(context).colorScheme.primaryContainer,
                child: Text(
                  'Kho ${session.warehouseId} · '
                  'Tầng ${session.tang} · '
                  'Kệ ${session.ke}\n'
                  'Ngày: ${_fmtDate(session.createdAt)}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),

              // ===== ITEMS =====
              Expanded(
                child: FutureBuilder<List<StocktakingItem>>(
                  future: _loadItems(),
                  builder: (context, itemSnap) {
                    if (!itemSnap.hasData) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    final items = itemSnap.data!;

                    if (items.isEmpty) {
                      return const Center(child: Text('Không có dữ liệu'));
                    }

                    return ListView.builder(
                      itemCount: items.length,
                      itemBuilder: (_, i) {
                        final item = items[i];

                        return Card(
                          child: ListTile(
                            title: Text(item.tenHang),
                            subtitle: Text(item.maHang),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.remove),
                                  onPressed: session.submitted
                                      ? null
                                      : () =>
                                            _updateQty(item, item.soLuong - 1),
                                ),
                                Text(
                                  item.soLuong.toString(),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.add),
                                  onPressed: session.submitted
                                      ? null
                                      : () =>
                                            _updateQty(item, item.soLuong + 1),
                                ),
                                IconButton(
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                  tooltip: 'Xoá hàng',
                                  onPressed: session.submitted
                                      ? null
                                      : () => _deleteItem(
                                          item,
                                          session.submitted,
                                        ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),

      // ===== SUBMIT =====
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12),
        child: FilledButton.icon(
          icon: submitState.submitting
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.cloud_upload),
          label: const Text('GỬI KIỂM KÊ'),
          onPressed: submitState.submitting
              ? null
              : () async {
                  final ok = await notifier.submitSession(widget.sessionId);

                  if (!context.mounted) return;

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        ok
                            ? 'Gửi kiểm kê thành công'
                            : submitState.error ?? 'Gửi kiểm kê thất bại',
                      ),
                    ),
                  );

                  if (ok) {
                    Navigator.pop(context);
                  }
                },
        ),
      ),
    );
  }

  String _fmtDate(DateTime d) {
    return '${d.day.toString().padLeft(2, '0')}/'
        '${d.month.toString().padLeft(2, '0')}/'
        '${d.year}';
  }
}
