import 'package:flutter/material.dart';
import 'package:augges/core/theme/app_colors.dart';
import 'package:augges/core/theme/app_text_styles.dart';
import 'package:augges/core/widgets/blur_circle.dart';
import 'package:augges/core/features/inventory/inventory_page.dart';

class StoreIntroPage extends StatelessWidget {
  const StoreIntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            /// DECOR
            Positioned(
              top: -80,
              right: -80,
              child: BlurCircle(
                size: 240,
                color: AppColors.primary.withValues(alpha: 0.08),
              ),
            ),
            Positioned(
              bottom: -80,
              left: -80,
              child: BlurCircle(
                size: 240,
                color: AppColors.primary.withValues(alpha: 0.12),
              ),
            ),

            /// BACK
            Positioned(
              top: 16,
              left: 16,
              child: IconButton(
                icon: const Icon(Icons.arrow_back_ios_new),
                color: Colors.white,
                onPressed: () => Navigator.pop(context),
              ),
            ),

            /// CONTENT
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 260,
                      height: 260,
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.black.withValues(alpha: 0.15),
                      ),
                      child: Image.asset(
                        "assets/logo/logo.png",
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 32),
                    const Text("MINHANH", style: AppTextStyles.title),
                    const SizedBox(height: 6),
                    const Text("OFFICIAL STORE", style: AppTextStyles.subtitle),
                    const SizedBox(height: 16),
                    const Text(
                      "\"Mặc chất mỗi ngày - Giá vẫn yêu thương\"",
                      textAlign: TextAlign.center,
                      style: AppTextStyles.slogan,
                    ),
                    const SizedBox(height: 40),
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const InventoryPage(),
                            ),
                          );
                        },
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Vào cửa hàng",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 8),
                            Icon(Icons.arrow_forward),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
