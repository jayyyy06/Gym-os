import 'package:flutter/material.dart';

/// GymOS — Progress Page
/// A premium, responsive Material 3 progress dashboard.
/// Light theme, orange accent. No external packages.

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});

  static const Color kBg = Color(0xFFF7F7F9);
  static const Color kOrange = Color(0xFFFF6B1A);
  static const Color kOrangeDark = Color(0xFFE85A0C);
  static const Color kInk = Color(0xFF1B1C1F);
  static const Color kSubInk = Color(0xFF8A8C93);
  static const Color kCard = Colors.white;
  static const Color kLine = Color(0xFFEFEFF2);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final double width = constraints.maxWidth;
            final bool isWide = width >= 900;
            final bool isTablet = width >= 600 && width < 900;
            final int gridColumns = isWide ? 4 : (isTablet ? 3 : 2);
            final double horizontalPadding = width >= 600 ? 32 : 20;
            final double contentMaxWidth = 1100;

            return Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: contentMaxWidth),
                child: ListView(
                  padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding,
                    vertical: 24,
                  ),
                  children: [
                    _Header(),
                    const SizedBox(height: 24),
                    _StatsGrid(columns: gridColumns),
                    const SizedBox(height: 20),
                    const _ProgressChartCard(),
                    const SizedBox(height: 20),
                    const _MotivationalQuoteCard(),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// HEADER
// ---------------------------------------------------------------------------

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Weekly Progress',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                  color: ProgressPage.kInk,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Mon, Jun 30 – Sun, Jul 06',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: ProgressPage.kSubInk,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: ProgressPage.kOrange.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(
            Icons.insights_rounded,
            color: ProgressPage.kOrange,
            size: 24,
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// STATS GRID
// ---------------------------------------------------------------------------

class _StatsGrid extends StatelessWidget {
  final int columns;
  const _StatsGrid({required this.columns});

  @override
  Widget build(BuildContext context) {
    final stats = <_StatCardData>[
      _StatCardData(
        label: 'Current Weight',
        value: '78.4',
        unit: 'kg',
        icon: Icons.monitor_weight_outlined,
        trend: '-0.6 kg this week',
        trendUp: false,
      ),
      _StatCardData(
        label: 'Workout Streak',
        value: '12',
        unit: 'days',
        icon: Icons.local_fire_department_rounded,
        trend: 'Personal best',
        trendUp: true,
      ),
      _StatCardData(
        label: 'Calories Burned',
        value: '4,280',
        unit: 'kcal',
        icon: Icons.bolt_rounded,
        trend: '+320 vs last week',
        trendUp: true,
      ),
      _StatCardData(
        label: 'Total Workouts',
        value: '186',
        unit: 'sessions',
        icon: Icons.fitness_center_rounded,
        trend: '5 this week',
        trendUp: true,
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: stats.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: columns == 2 ? 0.80 : 0.85,
      ),
      itemBuilder: (context, index) => _StatCard(data: stats[index]),
    );
  }
}

class _StatCardData {
  final String label;
  final String value;
  final String unit;
  final IconData icon;
  final String trend;
  final bool trendUp;

  _StatCardData({
    required this.label,
    required this.value,
    required this.unit,
    required this.icon,
    required this.trend,
    required this.trendUp,
  });
}

class _StatCard extends StatelessWidget {
  final _StatCardData data;
  const _StatCard({required this.data});

  @override
  Widget build(BuildContext context) {
  final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: ProgressPage.kLine),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: ProgressPage.kOrange.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(data.icon, color: ProgressPage.kOrange, size: 20),
          ),
          const SizedBox(height: 12),
          Text(
            data.label,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: ProgressPage.kSubInk,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                data.value,
                style: TextStyle(
  fontSize: 22,
  fontWeight: FontWeight.w800,
  color: theme.colorScheme.onSurface,
  letterSpacing: -0.3,
),
              ),
              const SizedBox(width: 4),
              Text(
                data.unit,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Icon(
                data.trendUp
                    ? Icons.arrow_upward_rounded
                    : Icons.arrow_downward_rounded,
                size: 13,
                color: data.trendUp
                    ? const Color(0xFF1FAA59)
                    : ProgressPage.kOrangeDark,
              ),
              const SizedBox(width: 3),
              Expanded(
                child: Text(
                  data.trend,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: data.trendUp
                        ? const Color(0xFF1FAA59)
                        : ProgressPage.kOrangeDark,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// PROGRESS CHART CARD (placeholder chart via CustomPainter)
// ---------------------------------------------------------------------------

class _ProgressChartCard extends StatelessWidget {
  const _ProgressChartCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
      decoration: BoxDecoration(
        color: ProgressPage.kCard,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: ProgressPage.kLine),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Training Load',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: ProgressPage.kInk,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Last 7 days',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                        color: ProgressPage.kSubInk,
                      ),
                    ),
                  ],
                ),
              ),
              _LegendDot(color: ProgressPage.kOrange, label: 'This week'),
            ],
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 160,
            width: double.infinity,
            child: CustomPaint(
              painter: _ChartPainter(),
            ),
          ),
          const SizedBox(height: 8),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _DayLabel('Mon'),
              _DayLabel('Tue'),
              _DayLabel('Wed'),
              _DayLabel('Thu'),
              _DayLabel('Fri'),
              _DayLabel('Sat'),
              _DayLabel('Sun'),
            ],
          ),
        ],
      ),
    );
  }
}

class _DayLabel extends StatelessWidget {
  final String text;
  const _DayLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: ProgressPage.kSubInk,
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
            color: ProgressPage.kSubInk,
          ),
        ),
      ],
    );
  }
}

class _ChartPainter extends CustomPainter {
  // Placeholder normalized data points (0..1) representing weekly load.
  final List<double> values = const [0.35, 0.55, 0.42, 0.68, 0.5, 0.82, 0.6];

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    // Grid lines
    final gridPaint = Paint()
      ..color = ProgressPage.kLine
      ..strokeWidth = 1;
    const int gridLines = 4;
    for (int i = 0; i <= gridLines; i++) {
      final double y = h - (h / gridLines) * i;
      canvas.drawLine(Offset(0, y), Offset(w, y), gridPaint);
    }

    if (values.isEmpty) return;

    final double stepX = w / (values.length - 1);
    final List<Offset> points = [];
    for (int i = 0; i < values.length; i++) {
      final double x = stepX * i;
      final double y = h - (values[i] * h);
      points.add(Offset(x, y));
    }

    // Gradient fill under the line
    final fillPath = Path()..moveTo(points.first.dx, h);
    for (final p in points) {
      fillPath.lineTo(p.dx, p.dy);
    }
    fillPath.lineTo(points.last.dx, h);
    fillPath.close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          ProgressPage.kOrange.withValues(alpha: 0.22),
          ProgressPage.kOrange.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawPath(fillPath, fillPaint);

    // Smooth-ish line using quadratic segments between points
    final linePath = Path()..moveTo(points.first.dx, points.first.dy);
    for (int i = 0; i < points.length - 1; i++) {
      final Offset p0 = points[i];
      final Offset p1 = points[i + 1];
      final Offset mid = Offset((p0.dx + p1.dx) / 2, (p0.dy + p1.dy) / 2);
      linePath.quadraticBezierTo(p0.dx, p0.dy, mid.dx, mid.dy);
    }
    linePath.lineTo(points.last.dx, points.last.dy);

    final linePaint = Paint()
      ..color = ProgressPage.kOrange
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(linePath, linePaint);

    // Point markers
    final dotPaint = Paint()..color = Colors.white;
    final dotStroke = Paint()
      ..color = ProgressPage.kOrange
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;
    for (final p in points) {
      canvas.drawCircle(p, 4.5, dotPaint);
      canvas.drawCircle(p, 4.5, dotStroke);
    }
  }

  @override
  bool shouldRepaint(covariant _ChartPainter oldDelegate) => false;
}

// ---------------------------------------------------------------------------
// MOTIVATIONAL QUOTE CARD
// ---------------------------------------------------------------------------

class _MotivationalQuoteCard extends StatelessWidget {
  const _MotivationalQuoteCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            ProgressPage.kOrange,
            ProgressPage.kOrangeDark,
          ],
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: ProgressPage.kOrange.withValues(alpha: 0.30),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.format_quote_rounded,
              color: Colors.white,
              size: 22,
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '“Discipline is choosing between what you want now and what you want most.”',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    height: 1.35,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Keep showing up — your streak is proof it works.',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                    color: Colors.white70,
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