import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// The single glass-card primitive every screen builds on.
/// rgba(255,255,255,0.72) fill • 20px blur • 0.45 white border • 20px radius.
class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final VoidCallback? onTap;
  final Gradient? gradient;

  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.radius = AppRadius.card,
    this.onTap,
    this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: Container(
              padding: padding,
              decoration: BoxDecoration(
                color: gradient == null ? AppColors.glassFill : null,
                gradient: gradient,
                borderRadius: BorderRadius.circular(radius),
                border: Border.all(color: AppColors.glassBorder, width: 1),
                boxShadow: AppShadows.floating,
              ),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

/// Soft floating gradient blobs used behind glass content (login screen,
/// empty states) to give the "calm, premium" atmosphere from the brief.
class AmbientBackground extends StatelessWidget {
  final Widget child;
  const AmbientBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(child: Container(color: AppColors.background)),
        Positioned(
          top: -80,
          left: -60,
          child: _blob(220, AppColors.primary.withOpacity(0.18)),
        ),
        Positioned(
          top: 160,
          right: -90,
          child: _blob(260, AppColors.secondary.withOpacity(0.16)),
        ),
        Positioned(
          bottom: -100,
          left: -40,
          child: _blob(240, AppColors.primary.withOpacity(0.10)),
        ),
        child,
      ],
    );
  }

  Widget _blob(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }
}

/// Small pill-shaped status chip, e.g. "🟢 Safe", "Uploaded", "Tracking".
class StatusChip extends StatelessWidget {
  final String label;
  final Color color;
  final IconData? icon;

  const StatusChip({super.key, required this.label, required this.color, this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: color.withOpacity(0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) Icon(icon, size: 14, color: color),
          if (icon != null) const SizedBox(width: 6),
          Text(label, style: AppText.bodySmall.copyWith(color: color, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
