import 'package:flutter/material.dart';

import '../showcase/kit.dart';

/// YallaGo (يلا جو) — Full-Featured E-Commerce App & Admin Control Panel.
class YallaGoDemo extends StatelessWidget {
  const YallaGoDemo({super.key, required this.step});

  final int step;

  static const Color night = Color(0xFF090D16);
  static const Color surface = Color(0xFF111827);
  static const Color green = Color(0xFF00FF88);
  static const Color accent = Color(0xFF3B82F6);
  static const Color purple = Color(0xFF8B5CF6);
  static const Color text = Color(0xFFF9FAFB);
  static const Color muted = Color(0xFF6B7280);
  static const Color border = Color(0x1F00FF88);

  static const List<String> _screens = [
    'storefront',
    'admin_dashboard',
    'product_crud',
    'fcm',
    'cart_hive',
  ];

  @override
  Widget build(BuildContext context) {
    final screen = _screens[step.clamp(0, _screens.length - 1)];
    return AppScreen(
      background: night,
      padding: EdgeInsets.zero,
      tone: DeviceScreenTone.dark,
      child: LiveScreenStack(
        screenKey: screen,
        child: switch (screen) {
          'storefront' => const _StorefrontView(),
          'admin_dashboard' => const _AdminDashboardView(),
          'product_crud' => const _ProductCrudView(),
          'fcm' => const _FcmView(),
          'cart_hive' => const _CartHiveView(),
          _ => const _StorefrontView(),
        },
      ),
    );
  }
}

class _StorefrontView extends StatelessWidget {
  const _StorefrontView();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      color: YallaGoDemo.night,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: YallaGoDemo.green.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.shopping_bag_rounded,
                      color: YallaGoDemo.green, size: 16),
                ),
                const SizedBox(width: 6),
                const Expanded(
                  child: Text(
                    'يلا جو • YallaGo',
                    style: TextStyle(
                      color: YallaGoDemo.text,
                      fontWeight: FontWeight.w800,
                      fontSize: 12,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: YallaGoDemo.accent.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'عميل',
                    style: TextStyle(
                      color: YallaGoDemo.accent,
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              decoration: BoxDecoration(
                color: YallaGoDemo.surface,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: YallaGoDemo.border),
              ),
              child: Row(
                children: const [
                  Icon(Icons.search_rounded, color: YallaGoDemo.muted, size: 14),
                  SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      'ابحث عن منتج أو قسم...',
                      style: TextStyle(
                        color: YallaGoDemo.muted,
                        fontSize: 10,
                        fontFamily: 'Cairo',
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    YallaGoDemo.green.withValues(alpha: 0.25),
                    YallaGoDemo.accent.withValues(alpha: 0.25),
                  ],
                ),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                    color: YallaGoDemo.green.withValues(alpha: 0.3)),
              ),
              child: Row(
                children: const [
                  Icon(Icons.local_offer_rounded,
                      color: YallaGoDemo.green, size: 18),
                  SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'عروض الشتاء الكبرى',
                          style: TextStyle(
                            color: YallaGoDemo.text,
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                            fontFamily: 'Cairo',
                          ),
                        ),
                        Text(
                          'خصومات تصل إلى 40%',
                          style: TextStyle(
                            color: YallaGoDemo.muted,
                            fontSize: 8.5,
                            fontFamily: 'Cairo',
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 6,
              mainAxisSpacing: 6,
              childAspectRatio: 1.3,
              children: const [
                _ProductTile('إلكترونيات', '142 منتج', Icons.devices_rounded),
                _ProductTile('ملابس', '98 منتج', Icons.checkroom_rounded),
                _ProductTile('أثاث', '64 منتج', Icons.chair_rounded),
                _ProductTile('عطور', '52 منتج', Icons.clean_hands_rounded),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ProductTile extends StatelessWidget {
  const _ProductTile(this.title, this.subtitle, this.icon);

  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: YallaGoDemo.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: YallaGoDemo.green, size: 16),
          const SizedBox(height: 2),
          Text(
            title,
            style: const TextStyle(
              color: YallaGoDemo.text,
              fontSize: 9.5,
              fontWeight: FontWeight.w700,
              fontFamily: 'Cairo',
            ),
          ),
          Text(
            subtitle,
            style: const TextStyle(
              color: YallaGoDemo.muted,
              fontSize: 8,
              fontFamily: 'Cairo',
            ),
          ),
        ],
      ),
    );
  }
}

class _AdminDashboardView extends StatelessWidget {
  const _AdminDashboardView();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      color: YallaGoDemo.night,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: YallaGoDemo.purple.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.admin_panel_settings_rounded,
                      color: YallaGoDemo.purple, size: 16),
                ),
                const SizedBox(width: 6),
                const Expanded(
                  child: Text(
                    'لوحة الأدمن • Admin Portal',
                    style: TextStyle(
                      color: YallaGoDemo.text,
                      fontWeight: FontWeight.w800,
                      fontSize: 11,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: YallaGoDemo.purple.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'Admin',
                    style: TextStyle(
                      color: YallaGoDemo.purple,
                      fontSize: 8.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: const [
                Expanded(
                  child: _DashStat(
                      'إجمالي المبيعات', '\$12,480', YallaGoDemo.green),
                ),
                SizedBox(width: 6),
                Expanded(
                  child: _DashStat(
                      'الطلبات النشطة', '340 Orders', YallaGoDemo.accent),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: const [
                Expanded(
                  child: _DashStat(
                      'المنتجات المتاحة', '128 Items', YallaGoDemo.purple),
                ),
                SizedBox(width: 6),
                Expanded(
                  child:
                      _DashStat('المستخدمين الجدد', '1,240', YallaGoDemo.text),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DashStat extends StatelessWidget {
  const _DashStat(this.title, this.value, this.color);

  final String title;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: YallaGoDemo.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: YallaGoDemo.muted,
              fontSize: 8.5,
              fontFamily: 'Cairo',
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProductCrudView extends StatelessWidget {
  const _ProductCrudView();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      color: YallaGoDemo.night,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'إدارة المنتجات • Add Product',
              style: TextStyle(
                color: YallaGoDemo.text,
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                fontFamily: 'Cairo',
              ),
            ),
            const SizedBox(height: 8),
            _CrudInput('اسم المنتج', 'Smart Watch 9'),
            const SizedBox(height: 5),
            _CrudInput('القسم', 'إلكترونيات'),
            const SizedBox(height: 5),
            _CrudInput('السعر', '\$199.00'),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: YallaGoDemo.surface,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: YallaGoDemo.border),
              ),
              child: Row(
                children: const [
                  Icon(Icons.image_rounded, color: YallaGoDemo.green, size: 16),
                  SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'تم رفع صورة عالية الجودة',
                      style: TextStyle(
                        color: YallaGoDemo.green,
                        fontSize: 9,
                        fontFamily: 'Cairo',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CrudInput extends StatelessWidget {
  const _CrudInput(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: YallaGoDemo.surface,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          Text(label,
              style: const TextStyle(
                  color: YallaGoDemo.muted, fontSize: 8.5, fontFamily: 'Cairo')),
          const Spacer(),
          Flexible(
            child: Text(
              value,
              style: const TextStyle(
                color: YallaGoDemo.text,
                fontSize: 9.5,
                fontWeight: FontWeight.w600,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _FcmView extends StatelessWidget {
  const _FcmView();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      color: YallaGoDemo.night,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: const [
                Icon(Icons.notifications_active_rounded,
                    color: YallaGoDemo.green, size: 16),
                SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'إرسال إشعارات FCM',
                    style: TextStyle(
                      color: YallaGoDemo.text,
                      fontWeight: FontWeight.w800,
                      fontSize: 11.5,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: YallaGoDemo.surface,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                    color: YallaGoDemo.green.withValues(alpha: 0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('عنوان الإشعار:',
                      style: TextStyle(
                          color: YallaGoDemo.muted,
                          fontSize: 8.5,
                          fontFamily: 'Cairo')),
                  Text('خصم خاص 20% لفترة محدودة! 🔥',
                      style: TextStyle(
                          color: YallaGoDemo.text,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Cairo')),
                  SizedBox(height: 4),
                  Text('المستهدفين: جميع العملاء (Broadcast)',
                      style: TextStyle(
                          color: YallaGoDemo.green,
                          fontSize: 8.5,
                          fontFamily: 'Cairo')),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.send_rounded, size: 14),
                label: const Text('بث الإشعار الآن',
                    style: TextStyle(fontFamily: 'Cairo', fontSize: 10.5)),
                style: FilledButton.styleFrom(
                  backgroundColor: YallaGoDemo.green,
                  foregroundColor: YallaGoDemo.night,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CartHiveView extends StatelessWidget {
  const _CartHiveView();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      color: YallaGoDemo.night,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: const [
                Icon(Icons.shopping_cart_rounded,
                    color: YallaGoDemo.green, size: 16),
                SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'سلة التسوق (Hive DB)',
                    style: TextStyle(
                      color: YallaGoDemo.text,
                      fontWeight: FontWeight.w800,
                      fontSize: 11.5,
                      fontFamily: 'Cairo',
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: YallaGoDemo.surface,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: const [
                  Icon(Icons.watch_rounded, color: YallaGoDemo.green, size: 18),
                  SizedBox(width: 6),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Smart Watch Series 9',
                            style: TextStyle(
                                color: YallaGoDemo.text,
                                fontSize: 9.5,
                                fontWeight: FontWeight.bold)),
                        Text('1x • \$199.00',
                            style: TextStyle(
                                color: YallaGoDemo.muted, fontSize: 8.5)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: YallaGoDemo.surface,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: YallaGoDemo.border),
              ),
              child: Row(
                children: const [
                  Text('الإجمالي:',
                      style: TextStyle(
                          color: YallaGoDemo.muted,
                          fontSize: 9.5,
                          fontFamily: 'Cairo')),
                  Spacer(),
                  Text('\$199.00',
                      style: TextStyle(
                          color: YallaGoDemo.green,
                          fontSize: 12.5,
                          fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
