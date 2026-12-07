import 'package:flutter/material.dart';

import '../showcase/kit.dart';

/// YallaGo (يلا جو) — Full-Featured E-Commerce Ecosystem & Admin Portal.
///
/// High-fidelity RTL presentation matching the real app screenshots, categories,
/// product cards, RBAC role-based views, FCM broadcaster, and Hive offline cart.
class YallaGoDemo extends StatelessWidget {
  const YallaGoDemo({super.key, required this.step});

  final int step;

  static const Color night = Color(0xFF090D16);
  static const Color surface = Color(0xFF111827);
  static const Color surfaceAlt = Color(0xFF1F2937);
  static const Color green = Color(0xFF00FF88);
  static const Color accent = Color(0xFF3B82F6);
  static const Color purple = Color(0xFF8B5CF6);
  static const Color text = Color(0xFFF9FAFB);
  static const Color muted = Color(0xFF9CA3AF);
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
      rtl: true,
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

class _Shot extends StatelessWidget {
  const _Shot(this.name);

  final String name;

  @override
  Widget build(BuildContext context) => Image.asset(
    'assets/matjarkom/$name.png',
    fit: BoxFit.cover,
    errorBuilder: (context, _, _) => FakeImage(
      size: const Size(double.infinity, double.infinity),
      from: YallaGoDemo.surfaceAlt,
      to: YallaGoDemo.surface,
      radius: 0,
      icon: Icons.shopping_bag_rounded,
      iconColor: Colors.white24,
    ),
  );
}

class _StorefrontView extends StatelessWidget {
  const _StorefrontView();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: YallaGoDemo.night,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Bar
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: YallaGoDemo.green.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                      border: Border.all(color: YallaGoDemo.green, width: 1.5),
                    ),
                    child: const Icon(
                      Icons.shopping_bag_rounded,
                      color: YallaGoDemo.green,
                      size: 16,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'يلا جو • YallaGo Store',
                          style: TextStyle(
                            color: YallaGoDemo.text,
                            fontWeight: FontWeight.w800,
                            fontSize: 12.5,
                            fontFamily: 'Cairo',
                          ),
                        ),
                        Text(
                          'التوصيل إلى: المنصورة، مصر 📍',
                          style: TextStyle(
                            color: YallaGoDemo.muted,
                            fontSize: 9.5,
                            fontFamily: 'Cairo',
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: YallaGoDemo.accent.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: YallaGoDemo.accent.withValues(alpha: 0.4),
                      ),
                    ),
                    child: const Text(
                      'واجهة العميل',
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
            ),
            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: YallaGoDemo.surface,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: YallaGoDemo.border),
                ),
                child: Row(
                  children: const [
                    Icon(
                      Icons.search_rounded,
                      color: YallaGoDemo.muted,
                      size: 16,
                    ),
                    SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'ابحث عن منتج، ماركة، أو قسم...',
                        style: TextStyle(
                          color: YallaGoDemo.muted,
                          fontSize: 10,
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ),
                    Icon(
                      Icons.tune_rounded,
                      color: YallaGoDemo.green,
                      size: 16,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Hero Banner Slider
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1E1E38), Color(0xFF0F172A)],
                  ),
                  border: Border.all(
                    color: YallaGoDemo.green.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: YallaGoDemo.green,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                'خصم 50%',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 8.5,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Cairo',
                                ),
                              ),
                            ),
                            const SizedBox(height: 2),
                            const Text(
                              'ساعات فاخرة وأجهزة حديثة',
                              style: TextStyle(
                                color: YallaGoDemo.text,
                                fontSize: 10.5,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Cairo',
                              ),
                            ),
                            const Text(
                              'توصيل مجاني لجميع طلبات اليوم',
                              style: TextStyle(
                                color: YallaGoDemo.muted,
                                fontSize: 8,
                                fontFamily: 'Cairo',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 68,
                      height: 68,
                      child: ClipRRect(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                        child: _Shot('hero_watch'),
                      ),
                    ),
                    const SizedBox(width: 6),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Categories Row
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                'الأقسام المميزة',
                style: TextStyle(
                  color: YallaGoDemo.text,
                  fontSize: 11.5,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Cairo',
                ),
              ),
            ),
            const SizedBox(height: 8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: const [
                  _CatChip('بقالة', 'cat_groceries'),
                  SizedBox(width: 8),
                  _CatChip('أثاث', 'cat_furniture'),
                  SizedBox(width: 8),
                  _CatChip('عطور', 'cat_fragrances'),
                  SizedBox(width: 8),
                  _CatChip('تجميل', 'cat_beauty'),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Products Section
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                'اخترنا لك اليوم',
                style: TextStyle(
                  color: YallaGoDemo.text,
                  fontSize: 11.5,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Cairo',
                ),
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: const [
                  Expanded(
                    child: _ProductCard(
                      title: 'لوحة ظلال العيون',
                      price: 'EGP 450',
                      oldPrice: 'EGP 550',
                      image: 'prod_palette',
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: _ProductCard(
                      title: 'ماسكارا احترافية',
                      price: 'EGP 180',
                      oldPrice: 'EGP 220',
                      image: 'prod_mascara',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

class _CatChip extends StatelessWidget {
  const _CatChip(this.label, this.image);

  final String label;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: YallaGoDemo.surface,
            border: Border.all(color: YallaGoDemo.border),
          ),
          child: ClipOval(child: _Shot(image)),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: YallaGoDemo.text,
            fontSize: 9,
            fontWeight: FontWeight.w600,
            fontFamily: 'Cairo',
          ),
        ),
      ],
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({
    required this.title,
    required this.price,
    required this.oldPrice,
    required this.image,
  });

  final String title;
  final String price;
  final String oldPrice;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: YallaGoDemo.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 70,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: YallaGoDemo.night,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: _Shot(image),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: YallaGoDemo.text,
              fontSize: 10,
              fontWeight: FontWeight.bold,
              fontFamily: 'Cairo',
            ),
          ),
          const SizedBox(height: 2),
          Wrap(
            spacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                price,
                style: const TextStyle(
                  color: YallaGoDemo.green,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                oldPrice,
                style: const TextStyle(
                  color: YallaGoDemo.muted,
                  fontSize: 8,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
            ],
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
                    border: Border.all(color: YallaGoDemo.purple),
                  ),
                  child: const Icon(
                    Icons.admin_panel_settings_rounded,
                    color: YallaGoDemo.purple,
                    size: 16,
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'لوحة تحكم الأدمن • Admin Portal',
                        style: TextStyle(
                          color: YallaGoDemo.text,
                          fontWeight: FontWeight.w800,
                          fontSize: 11.5,
                          fontFamily: 'Cairo',
                        ),
                      ),
                      Text(
                        'محمد نصر الدين • مدير النظام (RBAC)',
                        style: TextStyle(
                          color: YallaGoDemo.muted,
                          fontSize: 8.5,
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: YallaGoDemo.purple.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: YallaGoDemo.purple.withValues(alpha: 0.4),
                    ),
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
                    'إجمالي المبيعات',
                    'EGP 128,450',
                    YallaGoDemo.green,
                  ),
                ),
                SizedBox(width: 6),
                Expanded(
                  child: _DashStat(
                    'الطلبات اليومية',
                    '340 طلب',
                    YallaGoDemo.accent,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: const [
                Expanded(
                  child: _DashStat(
                    'المنتجات المتاحة',
                    '128 منتج',
                    YallaGoDemo.purple,
                  ),
                ),
                SizedBox(width: 6),
                Expanded(
                  child: _DashStat(
                    'المستخدمين النشطين',
                    '1,240 عميل',
                    YallaGoDemo.text,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'أحدث الطلبات الواردة',
              style: TextStyle(
                color: YallaGoDemo.text,
                fontSize: 10.5,
                fontWeight: FontWeight.bold,
                fontFamily: 'Cairo',
              ),
            ),
            const SizedBox(height: 6),
            const _OrderItem(
              'طلب #4820',
              'أحمد علي • EGP 650',
              'قيد التوصيل',
              YallaGoDemo.green,
            ),
            const SizedBox(height: 4),
            const _OrderItem(
              'طلب #4819',
              'سارة محمود • EGP 420',
              'مكتمل',
              YallaGoDemo.accent,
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

class _OrderItem extends StatelessWidget {
  const _OrderItem(this.id, this.info, this.status, this.color);

  final String id;
  final String info;
  final String status;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: YallaGoDemo.surface,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  id,
                  style: const TextStyle(
                    color: YallaGoDemo.text,
                    fontSize: 9.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  info,
                  style: const TextStyle(
                    color: YallaGoDemo.muted,
                    fontSize: 8.5,
                    fontFamily: 'Cairo',
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              status,
              style: TextStyle(
                color: color,
                fontSize: 8,
                fontWeight: FontWeight.bold,
                fontFamily: 'Cairo',
              ),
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
            Container(
              height: 60,
              width: double.infinity,
              decoration: BoxDecoration(
                color: YallaGoDemo.surface,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: YallaGoDemo.green.withValues(alpha: 0.4),
                ),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 8),
                  const SizedBox(
                    width: 44,
                    height: 44,
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(6)),
                      child: _Shot('prod_palette'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'تم رفع صورة المنتج بنجاح ✓',
                          style: TextStyle(
                            color: YallaGoDemo.green,
                            fontSize: 9.5,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Cairo',
                          ),
                        ),
                        Text(
                          'prod_palette.png • 1200x1200px',
                          style: TextStyle(
                            color: YallaGoDemo.muted,
                            fontSize: 8.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            _CrudInput('اسم المنتج', 'لوحة ظلال العيون المتقدمة'),
            const SizedBox(height: 5),
            _CrudInput('القسم', 'تجميل واعتناء'),
            const SizedBox(height: 5),
            _CrudInput('السعر الاصلي', 'EGP 550'),
            const SizedBox(height: 5),
            _CrudInput('السعر بعد التخفيض', 'EGP 450'),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.check_circle_rounded, size: 14),
                label: const Text(
                  'حفظ ونشر المنتج',
                  style: TextStyle(fontFamily: 'Cairo', fontSize: 10.5),
                ),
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
          Text(
            label,
            style: const TextStyle(
              color: YallaGoDemo.muted,
              fontSize: 8.5,
              fontFamily: 'Cairo',
            ),
          ),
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
                Icon(
                  Icons.notifications_active_rounded,
                  color: YallaGoDemo.green,
                  size: 16,
                ),
                SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'إرسال إشعارات FCM حية',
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
                  color: YallaGoDemo.green.withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'عنوان الإشعار:',
                    style: TextStyle(
                      color: YallaGoDemo.muted,
                      fontSize: 8.5,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  Text(
                    '🔥 خصم خاص 20% لعملاء يلا جو!',
                    style: TextStyle(
                      color: YallaGoDemo.text,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'محتوى الرسالة: استخدم كود YALLA20 واستمتع بتوصيل مجاني وخصم فوري عند الشراء الآن.',
                    style: TextStyle(
                      color: YallaGoDemo.muted,
                      fontSize: 8.5,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'المستهدفين: جميع العملاء (Broadcast 1,240)',
                    style: TextStyle(
                      color: YallaGoDemo.green,
                      fontSize: 8.5,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.send_rounded, size: 14),
                label: const Text(
                  'بث الإشعار الآن',
                  style: TextStyle(fontFamily: 'Cairo', fontSize: 10.5),
                ),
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
                Icon(
                  Icons.shopping_cart_rounded,
                  color: YallaGoDemo.green,
                  size: 16,
                ),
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
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: YallaGoDemo.green.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                children: const [
                  Icon(
                    Icons.offline_pin_rounded,
                    color: YallaGoDemo.green,
                    size: 12,
                  ),
                  SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      'بيانات مفهرسة ومحفوظة محلياً عبر Hive DB',
                      style: TextStyle(
                        color: YallaGoDemo.green,
                        fontSize: 8.5,
                        fontFamily: 'Cairo',
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            _CartRow('prod_palette', 'لوحة ظلال العيون', 'EGP 450'),
            const SizedBox(height: 4),
            _CartRow('prod_mascara', 'ماسكارا احترافية', 'EGP 180'),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: YallaGoDemo.surface,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: YallaGoDemo.border),
              ),
              child: Row(
                children: const [
                  Expanded(
                    child: Text(
                      'الإجمالي:',
                      style: TextStyle(
                        color: YallaGoDemo.muted,
                        fontSize: 9.5,
                        fontFamily: 'Cairo',
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                    'EGP 630',
                    style: TextStyle(
                      color: YallaGoDemo.green,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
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

class _CartRow extends StatelessWidget {
  const _CartRow(this.image, this.title, this.price);

  final String image;
  final String title;
  final String price;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: YallaGoDemo.surface,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 28,
            height: 28,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: _Shot(image),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: YallaGoDemo.text,
                    fontSize: 9.5,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Cairo',
                  ),
                ),
                Text(
                  '1x • $price',
                  style: const TextStyle(
                    color: YallaGoDemo.muted,
                    fontSize: 8.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
