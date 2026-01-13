import 'package:flutter/material.dart';
import '../../database/app_database.dart';
import 'stocktaking_repository.dart';
import '../scan/scan_screen.dart';
import 'package:uuid/uuid.dart';

class StocktakingPage extends StatefulWidget {
  const StocktakingPage({super.key});

  @override
  State<StocktakingPage> createState() => _StocktakingPageState();
}

class _StocktakingPageState extends State<StocktakingPage> {
  final _db = AppDatabase();
  late final _repo = StocktakingRepository(_db);

  final int _warehouseId = 1;
  String _tang = '1';
  String _ke = '1';

  final _uuid = const Uuid();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tạo phiên kiểm kê')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField(
              initialValue: _tang,
              items: List.generate(
                6,
                (i) => DropdownMenuItem(
                  value: '${i + 1}',
                  child: Text('Tầng ${i + 1}'),
                ),
              ),
              onChanged: (v) => setState(() => _tang = v!),
              decoration: const InputDecoration(labelText: 'Tầng'),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField(
              initialValue: _ke,
              items: List.generate(
                20,
                (i) => DropdownMenuItem(
                  value: '${i + 1}',
                  child: Text('Kệ ${i + 1}'),
                ),
              ),
              onChanged: (v) => setState(() => _ke = v!),
              decoration: const InputDecoration(labelText: 'Kệ'),
            ),
            const Spacer(),
            ElevatedButton.icon(
              icon: const Icon(Icons.qr_code_scanner),
              label: const Text('Bắt đầu quét'),
              onPressed: _startScan,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _startScan() async {
    final hasDup = await _repo.hasDuplicateSession(
      warehouseId: _warehouseId,
      tang: _tang,
      ke: _ke,
    );

    if (hasDup && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Đã có phiên kiểm kê chưa gửi')),
      );
      return;
    }

    final sessionId = _uuid.v4();

    await _repo.createSession(
      id: sessionId,
      warehouseId: _warehouseId,
      tang: _tang,
      ke: _ke,
    );

    if (!mounted) return;

    final scannedItems = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ScanScreen()),
    );

    if (scannedItems == null) return;

    await _repo.saveItems(
      sessionId,
      scannedItems.map<StocktakingItemsCompanion>((e) {
        return StocktakingItemsCompanion.insert(
          sessionId: sessionId,
          maHang: e.code,
          tenHang: e.name,
          soLuong: e.quantity,
        );
      }).toList(),
    );

    if (mounted) Navigator.pop(context);
  }
}
