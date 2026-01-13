import 'package:augges/core/features/scan/product_cache.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'scan_provider.dart';

class ScanScreen extends ConsumerStatefulWidget {
  const ScanScreen({super.key});

  @override
  ConsumerState<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends ConsumerState<ScanScreen> {
  late MobileScannerController _controller;

  DetectionSpeed _speed = DetectionSpeed.noDuplicates;

  Key _scannerKey = const ValueKey('scanner_safe');

  String? _lastCode;
  DateTime? _lastTime;
  static const int _cooldownMs = 1000;

  @override
  void initState() {
    super.initState();
    _controller = _buildController();
    ref.read(scanProvider.notifier).clear();
  }

  MobileScannerController _buildController() {
    return MobileScannerController(
      detectionSpeed: _speed,
      facing: CameraFacing.back,
      formats: const [BarcodeFormat.code128],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // ================== SCAN ==================

  void _onDetect(BarcodeCapture capture) {
    for (final b in capture.barcodes) {
      final raw = b.rawValue;
      if (raw == null || raw.isEmpty) continue;

      final code = raw.trim();
      final now = DateTime.now();

      if (_lastCode == code &&
          _lastTime != null &&
          now.difference(_lastTime!).inMilliseconds < _cooldownMs) {
        return;
      }

      _lastCode = code;
      _lastTime = now;

      // 1️⃣ scan ngay
      final notifier = ref.read(scanProvider.notifier);
      notifier.scanFast(code);

      // 2️⃣ fetch tên nền
      ProductCache.instance.getName(code).then((name) {
        notifier.updateName(code, name);
      });

      break;
    }
  }

  // ================== TOGGLE MODE ==================

  void _toggleMode() {
    final newSpeed = _speed == DetectionSpeed.noDuplicates
        ? DetectionSpeed.unrestricted
        : DetectionSpeed.noDuplicates;

    setState(() {
      _speed = newSpeed;
      _scannerKey = ValueKey(
        newSpeed == DetectionSpeed.noDuplicates
            ? 'scanner_safe'
            : 'scanner_fast',
      );
    });

    _controller.dispose();
    _controller = MobileScannerController(
      detectionSpeed: newSpeed,
      facing: CameraFacing.back,
      formats: const [BarcodeFormat.code128],
    );
  }

  // ================== UI ==================

  @override
  Widget build(BuildContext context) {
    final items = ref.watch(scanProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quét kiểm kê'),
        actions: [
          IconButton(
            tooltip: _speed == DetectionSpeed.noDuplicates
                ? 'Chế độ an toàn'
                : 'Chế độ nhanh',
            icon: Icon(
              _speed == DetectionSpeed.noDuplicates
                  ? Icons.shield
                  : Icons.flash_on,
            ),
            onPressed: _toggleMode,
          ),
          IconButton(
            icon: const Icon(Icons.flashlight_on),
            onPressed: () => _controller.toggleTorch(),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: MobileScanner(
              key: _scannerKey,
              controller: _controller,
              onDetect: _onDetect,
            ),
          ),
          Expanded(
            flex: 3,
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (_, i) {
                final item = items[i];
                return ListTile(
                  title: Text(item.name),
                  subtitle: Text(item.code),
                  trailing: Text(
                    'SL: ${item.quantity}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.check),
        label: Text('XONG (${items.length})'),
        onPressed: items.isEmpty ? null : () => Navigator.pop(context, items),
      ),
    );
  }
}
