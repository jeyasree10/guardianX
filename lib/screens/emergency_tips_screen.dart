import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';

class EmergencyTipsScreen extends StatelessWidget {
  const EmergencyTipsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tips = [
      (icon: Icons.sports_martial_arts_rounded, title: 'Self Defence', subtitle: 'Quick moves to create distance & escape', color: AppColors.primary),
      (icon: Icons.local_police_rounded, title: 'Nearest Police Station', subtitle: 'Mumbai Police Station · 1.2 km away', color: AppColors.accent),
      (icon: Icons.call_rounded, title: 'Emergency Numbers', subtitle: 'Police 100 · Women Helpline 1091', color: AppColors.success),
      (icon: Icons.directions_walk_rounded, title: 'Safe Travel Tips', subtitle: 'Stay alert, share your trip, trust your gut', color: AppColors.secondary),
      (icon: Icons.medical_services_rounded, title: 'Medical Help', subtitle: 'First-aid basics & nearby hospitals', color: AppColors.warning),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: Text('Emergency Tips', style: AppText.h3)),
      body: AmbientBackground(
        child: ListView.separated(
          padding: const EdgeInsets.all(20),
          itemCount: tips.length,
          separatorBuilder: (_, __) => const SizedBox(height: 14),
          itemBuilder: (context, i) {
            final t = tips[i];
            return GlassCard(
              onTap: () {},
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: t.color.withOpacity(0.12), borderRadius: BorderRadius.circular(14)),
                    child: Icon(t.icon, color: t.color, size: 22),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(t.title, style: AppText.body.copyWith(fontWeight: FontWeight.w600)),
                        Text(t.subtitle, style: AppText.caption),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
