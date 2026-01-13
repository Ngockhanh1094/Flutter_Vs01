import 'package:augges/core/features/inventory/inventory_state.dart';
import 'package:augges/core/features/stocktaking/stocktaking_list_page.dart';
import 'package:augges/core/features/store_intro/store_intro_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:augges/core/features/inventory/inventory_controller.dart';
import 'package:augges/core/theme/app_colors.dart';
import 'inventory_models.dart';

class InventoryPage extends ConsumerStatefulWidget {
  const InventoryPage({super.key});

  @override
  ConsumerState<InventoryPage> createState() => _InventoryPageState();
}

class _InventoryPageState extends ConsumerState<InventoryPage> {
  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(inventoryControllerProvider);
    final controller = ref.read(inventoryControllerProvider.notifier);
    final items = controller.filteredItems;

    return Scaffold(
      backgroundColor: AppColors.bg,

      // ================= APP BAR =================
      appBar: AppBar(
        backgroundColor: AppColors.bg,
        elevation: 0,
        centerTitle: true,
        leading: const BackButton(),
        title: const Text(
          'Kiểm tra tồn kho',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      // ================= BODY =================
      body: Column(
        children: [
          _searchSection(controller, state.loading),
          _filterSection(controller, state.filter),
          _header(state.items.length),

          Expanded(
            child: state.loading
                ? const Center(child: CircularProgressIndicator())
                : items.isEmpty
                ? const _EmptyView()
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
                    itemCount: items.length,
                    itemBuilder: (_, i) {
                      final item = items[i];
                      return _inventoryCard(item);
                    },
                  ),
          ),
        ],
      ),

      // ================= FAB =================
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () {},
        child: const Icon(Icons.qr_code_scanner),
      ),

      // ================= BOTTOM BAR =================
      bottomNavigationBar: _bottomBar(),
    );
  }

  // ============================================================
  // SEARCH
  // ============================================================

  Widget _searchSection(InventoryController controller, bool loading) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _searchCtrl,
                  enabled: !loading,
                  decoration: InputDecoration(
                    hintText: 'Nhập mã hàng (VD: APS)',
                    hintStyle: const TextStyle(color: AppColors.textSecondary),
                    filled: true,
                    fillColor: AppColors.card,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: (value) {
                    if (_searchCtrl.text.isEmpty) {
                      controller.search('');
                    }
                  },
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.qr_code),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              onPressed: loading
                  ? null
                  : () {
                      final keyword = _searchCtrl.text.trim();
                      if (keyword.isEmpty) return;

                      // Ẩn bàn phím
                      FocusScope.of(context).unfocus();

                      controller.search(keyword);
                    },
              icon: loading
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.search, color: Colors.white),
              label: Text(
                loading ? 'Đang tìm...' : 'Tìm kiếm',
                style: const TextStyle(color: Colors.white),
              ),
              style: ElevatedButton.styleFrom(
                disabledBackgroundColor: AppColors.primary.withValues(
                  alpha: .6,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // FILTER
  // ============================================================

  Widget _filterSection(
    InventoryController controller,
    InventoryFilter current,
  ) {
    final filters = {
      InventoryFilter.all: 'Tất cả',
      InventoryFilter.conHang: 'Còn hàng',
      InventoryFilter.sapHet: 'Sắp hết',
      InventoryFilter.hetHang: 'Hết hàng',
    };

    return SizedBox(
      height: 44,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: filters.entries.map((e) {
          final selected = current == e.key;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(e.value),
              selected: selected,

              onSelected: (_) => controller.setFilter(e.key),
            ),
          );
        }).toList(),
      ),
    );
  }

  // ============================================================
  // HEADER
  // ============================================================

  Widget _header(int total) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Kết quả ($total)',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const Text('EndDay', style: TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  // ============================================================
  // CARD
  // ============================================================

  Widget _inventoryCard(InventoryData item) {
    final qty = item.soLuong;

    Color color;
    String label;

    if (qty == 0) {
      color = Colors.red;
      label = 'Hết hàng';
    } else if (qty <= 5) {
      color = Colors.orange;
      label = 'Sắp hết';
    } else {
      color = Colors.green;
      label = 'Còn hàng';
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          _itemImage(context, item),
          const SizedBox(width: 12),

          // INFO
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.tenHang,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  'Mã: ${item.maHang}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.tenKho,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),

          // STATUS
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: .15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                qty.toString().padLeft(2, '0'),
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const Text(
                'TỒN',
                style: TextStyle(fontSize: 10, color: AppColors.textSecondary),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // BOTTOM BAR
  // ============================================================

  Widget _bottomBar() {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      elevation: 8,
      color: AppColors.card,
      child: SizedBox(
        height: 64,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavItem(
              icon: Icons.home,
              label: 'Trang chủ',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const StoreIntroPage()),
                );
              },
            ),
            _NavItem(
              icon: Icons.inventory_2,
              label: 'Tồn kho',
              active: true,
              onTap: () {},
            ),
            const SizedBox(width: 48),
            _NavItem(
              icon: Icons.history,
              label: 'Kiểm kê',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const StocktakingListPage(),
                  ),
                );
              },
            ),
            _NavItem(icon: Icons.settings, label: 'Cài đặt', onTap: () {}),
          ],
        ),
      ),
    );
  }
}

void _openImageFullscreen(BuildContext context, String moTa) {
  Navigator.of(context).push(
    MaterialPageRoute(
      fullscreenDialog: true,
      builder: (_) => _FullscreenImagePage(imageUrl: moTa),
    ),
  );
}

// ============================================================
// EMPTY VIEW
// ============================================================

class _EmptyView extends StatelessWidget {
  const _EmptyView();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Không có dữ liệu',
        style: TextStyle(color: AppColors.textSecondary),
      ),
    );
  }
}

// ============================================================
// NAV ITEM
// ============================================================

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback? onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    this.active = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.iconActive : AppColors.iconInactive;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: color,
                fontWeight: active ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// FULLSCREEN IMAGE PAGE
// ============================================================

class _FullscreenImagePage extends StatelessWidget {
  final String imageUrl;

  const _FullscreenImagePage({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: Center(
        child: InteractiveViewer(
          minScale: 1,
          maxScale: 4,
          child: Image.network(
            imageUrl,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) =>
                const Icon(Icons.broken_image, color: Colors.white, size: 80),
          ),
        ),
      ),
    );
  }
}

@override
Widget _itemImage(BuildContext context, InventoryData item) {
  if (item.moTa.isEmpty) {
    return Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        color: Colors.black12,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Icon(Icons.image_not_supported),
    );
  }

  return GestureDetector(
    onTap: () => _openImageFullscreen(context, item.moTa),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(
        item.moTa,
        width: 64,
        height: 64,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(
          width: 64,
          height: 64,
          color: Colors.black12,
          child: const Icon(Icons.broken_image),
        ),
      ),
    ),
  );
}
