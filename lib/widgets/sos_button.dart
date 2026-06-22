import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// The hero SOS control. Two outer rings pulse outward continuously while a
/// solid coral-gradient core stays put — "calm until you need it" motion.
class SosButton extends StatefulWidget {
  final VoidCallback onActivate;
  final double size;

  const SosButton({super.key, required this.onActivate, this.size = 160});

  @override
  State<SosButton> createState() => _SosButtonState();
}

class _SosButtonState extends State<SosButton> with TickerProviderStateMixin {
  late final AnimationController _pulseController;
  bool _pressed = false;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: widget.onActivate,
      child: SizedBox(
        width: widget.size * 1.8,
        height: widget.size * 1.8,
        child: AnimatedBuilder(
          animation: _pulseController,
          builder: (context, _) {
            return Stack(
              alignment: Alignment.center,
              children: [
                _ring(0.0),
                _ring(0.5),
                AnimatedScale(
                  scale: _pressed ? 0.94 : 1.0,
                  duration: const Duration(milliseconds: 120),
                  child: Container(
                    width: widget.size,
                    height: widget.size,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: AppColors.sosGradient,
                      boxShadow: AppShadows.sos,
                      border: Border.all(color: Colors.white.withOpacity(0.5), width: 3),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.warning_amber_rounded, color: Colors.white, size: 34),
                        const SizedBox(height: 4),
                        Text(
                          'SOS',
                          style: AppText.h2.copyWith(
                            color: Colors.white,
                            letterSpacing: 1.5,
                          ),
                        ),
                        Text(
                          'Tap to alert',
                          style: AppText.caption.copyWith(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _ring(double offset) {
    final t = (_pulseController.value + offset) % 1.0;
    final scale = 1.0 + t * 0.8;
    final opacity = (1.0 - t).clamp(0.0, 1.0);
    return Opacity(
      opacity: opacity * 0.45,
      child: Transform.scale(
        scale: scale,
        child: Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.accent, width: 2),
          ),
        ),
      ),
    );
  }
}
