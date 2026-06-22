import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';

class JourneyScreen extends StatefulWidget {
  const JourneyScreen({super.key});

  @override
  State<JourneyScreen> createState() => _JourneyScreenState();
}

class _JourneyScreenState extends State<JourneyScreen> {
  bool _started = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Full-screen "map" placeholder — swap for GoogleMap widget with real API key.
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFE0ECFF), Color(0xFFF8FAFC)],
                ),
              ),
              child: CustomPaint(painter: _RoutePainter()),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          const Icon(Icons.flag_rounded, color: AppColors.primary, size: 18),
                          const SizedBox(width: 6),
                          Expanded(child: Text('Destination: Bandra West', style: AppText.body.copyWith(fontWeight: FontWeight.w600))),
                        ]),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(child: _stat('ETA', '12 min')),
                            Expanded(child: _stat('Speed', '28 km/h')),
                            Expanded(child: _stat('Safety Score', '8.6 / 10', color: AppColors.success)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  GlassCard(
                    child: Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () => setState(() => _started = !_started),
                            icon: Icon(_started ? Icons.stop_circle_rounded : Icons.play_circle_fill_rounded),
                            label: Text(_started ? 'Stop Journey' : 'Start Journey'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _started ? AppColors.accent : AppColors.primary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        IconButton.filledTonal(
                          onPressed: () {},
                          icon: const Icon(Icons.ios_share_rounded),
                          tooltip: 'Share Trip',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 90),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _stat(String k, String v, {Color color = AppColors.textPrimary}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(k, style: AppText.caption),
        Text(v, style: AppText.body.copyWith(fontWeight: FontWeight.w600, color: color)),
      ],
    );
  }
}

/// Decorative dashed route line + two pins, stands in for a real Google Map
/// (wire up google_maps_flutter with an API key for production).
class _RoutePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primary.withOpacity(0.5)
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..moveTo(size.width * 0.2, size.height * 0.3)
      ..quadraticBezierTo(size.width * 0.5, size.height * 0.15, size.width * 0.75, size.height * 0.55)
      ..quadraticBezierTo(size.width * 0.6, size.height * 0.75, size.width * 0.5, size.height * 0.85);

    _drawDashedPath(canvas, path, paint);

    final pinPaint = Paint()..color = AppColors.success;
    canvas.drawCircle(Offset(size.width * 0.2, size.height * 0.3), 8, pinPaint);
    final destPaint = Paint()..color = AppColors.accent;
    canvas.drawCircle(Offset(size.width * 0.5, size.height * 0.85), 8, destPaint);
  }

  void _drawDashedPath(Canvas canvas, Path path, Paint paint) {
    const dashWidth = 8.0, dashSpace = 6.0;
    for (final metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        canvas.drawPath(metric.extractPath(distance, distance + dashWidth), paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
