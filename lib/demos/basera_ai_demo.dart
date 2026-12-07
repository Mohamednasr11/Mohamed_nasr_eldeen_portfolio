import 'package:flutter/material.dart';

import '../showcase/kit.dart';

/// Bassera AI (بصيرة) — AI-Powered Product Feasibility & Launch Success Predictor.
class BaseraAiDemo extends StatelessWidget {
  const BaseraAiDemo({super.key, required this.step});

  final int step;

  static const Color night = Color(0xFF070B14);
  static const Color surface = Color(0xFF0F172A);
  static const Color cyan = Color(0xFF00D4FF);
  static const Color purple = Color(0xFF7B61FF);
  static const Color green = Color(0xFF00FF88);
  static const Color text = Color(0xFFF1F5F9);
  static const Color muted = Color(0xFF64748B);
  static const Color border = Color(0x1F00D4FF);

  static const List<String> _screens = [
    'wizard',
    'predicting',
    'score',
    'economics',
    'pdf',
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
          'wizard' => const _WizardView(),
          'predicting' => const _PredictingView(),
          'score' => const _ScoreView(),
          'economics' => const _EconomicsView(),
          'pdf' => const _PdfView(),
          _ => const _WizardView(),
        },
      ),
    );
  }
}

class _WizardView extends StatelessWidget {
  const _WizardView();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      color: BaseraAiDemo.night,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: BaseraAiDemo.cyan.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.analytics_rounded,
                    color: BaseraAiDemo.cyan,
                    size: 16,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'بصيرة • BASSERA AI',
                        style: TextStyle(
                          color: BaseraAiDemo.text,
                          fontWeight: FontWeight.w800,
                          fontSize: 12,
                          fontFamily: 'Cairo',
                        ),
                      ),
                      Text(
                        'تقييم الجدوى • Step 3/6',
                        style: TextStyle(
                          color: BaseraAiDemo.muted,
                          fontSize: 10,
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
                    color: BaseraAiDemo.green.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: BaseraAiDemo.green.withValues(alpha: 0.3),
                    ),
                  ),
                  child: const Text(
                    'جودة 95%',
                    style: TextStyle(
                      color: BaseraAiDemo.green,
                      fontSize: 9.5,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: 0.5,
                backgroundColor: BaseraAiDemo.surface,
                color: BaseraAiDemo.cyan,
                minHeight: 5,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: BaseraAiDemo.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: BaseraAiDemo.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'المؤشرات المالية والسوقية',
                    style: TextStyle(
                      color: BaseraAiDemo.text,
                      fontWeight: FontWeight.w700,
                      fontSize: 11.5,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  SizedBox(height: 8),
                  _FormField(
                    label: 'سعر البيع المتوقع',
                    value: '\$49.00 / month',
                    icon: Icons.attach_money_rounded,
                  ),
                  SizedBox(height: 6),
                  _FormField(
                    label: 'تكلفة الاستحواذ (CAC)',
                    value: '\$12.50',
                    icon: Icons.people_outline_rounded,
                  ),
                  SizedBox(height: 6),
                  _FormField(
                    label: 'حجم السوق (TAM)',
                    value: '165,000 Users',
                    icon: Icons.pie_chart_outline_rounded,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.psychology_rounded, size: 16),
                label: const Text(
                  'بدء تحليل الذكاء الاصطناعي',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: BaseraAiDemo.cyan,
                  foregroundColor: BaseraAiDemo.night,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FormField extends StatelessWidget {
  const _FormField({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: BaseraAiDemo.night,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Row(
        children: [
          Icon(icon, color: BaseraAiDemo.cyan, size: 14),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: BaseraAiDemo.muted,
                    fontSize: 9,
                    fontFamily: 'Cairo',
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    color: BaseraAiDemo.text,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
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

class _PredictingView extends StatelessWidget {
  const _PredictingView();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      color: BaseraAiDemo.night,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: BaseraAiDemo.purple.withValues(alpha: 0.15),
                border: Border.all(color: BaseraAiDemo.purple, width: 2),
              ),
              child: const Icon(
                Icons.auto_awesome_rounded,
                color: BaseraAiDemo.purple,
                size: 26,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'التنبؤ بواسطة نموذج ML',
              style: TextStyle(
                color: BaseraAiDemo.text,
                fontSize: 14,
                fontWeight: FontWeight.w800,
                fontFamily: 'Cairo',
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'فحص أكثر من 165,000 حالة إطلاق...',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: BaseraAiDemo.muted,
                fontSize: 10.5,
                fontFamily: 'Cairo',
              ),
            ),
            const SizedBox(height: 14),
            _PhaseItem(
              text: 'تنظيف البيانات (Data Quality Engine)',
              done: true,
            ),
            const SizedBox(height: 6),
            _PhaseItem(text: 'نموذج Scikit-Learn DecisionTree', done: true),
            const SizedBox(height: 6),
            _PhaseItem(text: 'حساب مؤشرات Unit Economics', done: false),
            const SizedBox(height: 6),
            _PhaseItem(text: 'توليد التقرير التنفيذي بالـ PDF', done: false),
          ],
        ),
      ),
    );
  }
}

class _PhaseItem extends StatelessWidget {
  const _PhaseItem({required this.text, required this.done});

  final String text;
  final bool done;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: BaseraAiDemo.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: done
              ? BaseraAiDemo.green.withValues(alpha: 0.3)
              : Colors.white.withValues(alpha: 0.05),
        ),
      ),
      child: Row(
        children: [
          Icon(
            done ? Icons.check_circle_rounded : Icons.hourglass_top_rounded,
            color: done ? BaseraAiDemo.green : BaseraAiDemo.cyan,
            size: 14,
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: done ? BaseraAiDemo.text : BaseraAiDemo.muted,
                fontSize: 10,
                fontFamily: 'Cairo',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ScoreView extends StatelessWidget {
  const _ScoreView();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      color: BaseraAiDemo.night,
      child: SingleChildScrollView(
        child: Column(
          children: [
            const Text(
              'نتيجة تقييم الجدوى والتنبؤ',
              style: TextStyle(
                color: BaseraAiDemo.text,
                fontSize: 13.5,
                fontWeight: FontWeight.w800,
                fontFamily: 'Cairo',
              ),
            ),
            const SizedBox(height: 12),
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: BaseraAiDemo.surface,
                border: Border.all(color: BaseraAiDemo.green, width: 3),
                boxShadow: [
                  BoxShadow(
                    color: BaseraAiDemo.green.withValues(alpha: 0.25),
                    blurRadius: 16,
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    '88%',
                    style: TextStyle(
                      color: BaseraAiDemo.green,
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    'احتمالية النجاح',
                    style: TextStyle(
                      color: BaseraAiDemo.muted,
                      fontSize: 8.5,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: BaseraAiDemo.surface,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: BaseraAiDemo.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'عوامل النجاح الرئيسية:',
                    style: TextStyle(
                      color: BaseraAiDemo.cyan,
                      fontWeight: FontWeight.w700,
                      fontSize: 11,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  SizedBox(height: 4),
                  _BulletText('هامش مجزي مقارنة بتكلفة الاستحواذ'),
                  SizedBox(height: 3),
                  _BulletText('طلب سوقي قوي وفجوة تنافسية واضحة'),
                  SizedBox(height: 3),
                  _BulletText('نقطة تعادل منخفضة (Break-even)'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BulletText extends StatelessWidget {
  const _BulletText(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.check_rounded, color: BaseraAiDemo.green, size: 12),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: BaseraAiDemo.text,
              fontSize: 9.5,
              fontFamily: 'Cairo',
            ),
          ),
        ),
      ],
    );
  }
}

class _EconomicsView extends StatelessWidget {
  const _EconomicsView();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      color: BaseraAiDemo.night,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'تحليل Unit Economics',
              style: TextStyle(
                color: BaseraAiDemo.text,
                fontSize: 13.5,
                fontWeight: FontWeight.w800,
                fontFamily: 'Cairo',
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: const [
                Expanded(
                  child: _StatCard(
                    title: 'هامش الربح',
                    value: '42%',
                    color: BaseraAiDemo.green,
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: _StatCard(
                    title: 'هدف التعادل',
                    value: '210 Units',
                    color: BaseraAiDemo.cyan,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: BaseraAiDemo.surface,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: BaseraAiDemo.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'تحليل الحساسية المالية (±10%)',
                    style: TextStyle(
                      color: BaseraAiDemo.text,
                      fontWeight: FontWeight.w700,
                      fontSize: 10.5,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  SizedBox(height: 8),
                  _BarRow(
                    label: 'المسار المتفائل (+10%)',
                    progress: 0.85,
                    color: BaseraAiDemo.green,
                  ),
                  SizedBox(height: 4),
                  _BarRow(
                    label: 'المسار الأساسي',
                    progress: 0.65,
                    color: BaseraAiDemo.cyan,
                  ),
                  SizedBox(height: 4),
                  _BarRow(
                    label: 'المسار التحفظي (-10%)',
                    progress: 0.45,
                    color: BaseraAiDemo.purple,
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

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.title,
    required this.value,
    required this.color,
  });

  final String title;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: BaseraAiDemo.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: BaseraAiDemo.muted,
              fontSize: 9,
              fontFamily: 'Cairo',
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 13.5,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _BarRow extends StatelessWidget {
  const _BarRow({
    required this.label,
    required this.progress,
    required this.color,
  });

  final String label;
  final double progress;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: BaseraAiDemo.muted,
            fontSize: 8.5,
            fontFamily: 'Cairo',
          ),
        ),
        const SizedBox(height: 2),
        ClipRRect(
          borderRadius: BorderRadius.circular(3),
          child: LinearProgressIndicator(
            value: progress,
            backgroundColor: BaseraAiDemo.night,
            color: color,
            minHeight: 4,
          ),
        ),
      ],
    );
  }
}

class _PdfView extends StatelessWidget {
  const _PdfView();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      color: BaseraAiDemo.night,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: BaseraAiDemo.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: BaseraAiDemo.cyan.withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.picture_as_pdf_rounded,
                    color: BaseraAiDemo.cyan,
                    size: 28,
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'تقرير دراسة الجدوى التنفيذي (PDF)',
                    style: TextStyle(
                      color: BaseraAiDemo.text,
                      fontWeight: FontWeight.w800,
                      fontSize: 11.5,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  const Text(
                    'إنشاء ReportLab & Jinja2',
                    style: TextStyle(
                      color: BaseraAiDemo.muted,
                      fontSize: 9,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'تقرير جدوى: منصة SaaS',
                          style: TextStyle(
                            color: Colors.black87,
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                            fontFamily: 'Cairo',
                          ),
                        ),
                        Divider(height: 6),
                        Text(
                          '• احتمالية النجاح: 88%\n• الهامش: 42%\n• التعادل: 210 وحدة',
                          style: TextStyle(
                            color: Colors.black54,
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
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.download_rounded, size: 14),
                    label: const Text(
                      'تحميل PDF',
                      style: TextStyle(fontFamily: 'Cairo', fontSize: 10),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: BaseraAiDemo.cyan,
                      side: const BorderSide(color: BaseraAiDemo.cyan),
                      padding: const EdgeInsets.symmetric(vertical: 6),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.share_rounded, size: 14),
                    label: const Text(
                      'مشاركة',
                      style: TextStyle(fontFamily: 'Cairo', fontSize: 10),
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: BaseraAiDemo.cyan,
                      foregroundColor: BaseraAiDemo.night,
                      padding: const EdgeInsets.symmetric(vertical: 6),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
