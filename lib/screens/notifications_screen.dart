import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import '../models/demo_data.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final steps = DemoData.timeline;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: Text('Live Status', style: AppText.h3)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                const Icon(Icons.warning_amber_rounded, color: AppColors.accent),
                const SizedBox(width: 8),
                Text('SOS Alert — In Progress', style: AppText.h3),
              ]),
              const SizedBox(height: 20),
              ...List.generate(steps.length, (i) {
                final s = steps[i];
                final isLast = i == steps.length - 1;
                return IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        children: [
                          Container(
                            width: 22,
                            height: 22,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: s.done ? AppColors.success : AppColors.borderColor,
                            ),
                            child: s.done ? const Icon(Icons.check, size: 14, color: Colors.white) : null,
                          ),
                          if (!isLast)
                            Expanded(
                              child: Container(
                                width: 2,
                                color: s.done ? AppColors.success.withOpacity(0.4) : AppColors.borderColor,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 22),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                s.title,
                                style: AppText.body.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: s.done ? AppColors.textPrimary : AppColors.textSecondary,
                                ),
                              ),
                              Text(s.time, style: AppText.caption),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
