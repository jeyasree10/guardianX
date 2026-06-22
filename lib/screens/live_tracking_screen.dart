import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';

class LiveTrackingScreen extends StatelessWidget {
  const LiveTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFFE0ECFF), Color(0xFFF8FAFC)],
                ),
              ),
            ),
          ),
          // Marker layout — swap for a real GoogleMap widget in production.
          Positioned(top: 140, left: 60, child: _marker(Icons.person_pin_circle_rounded, AppColors.primary, 'You')),
          Positioned(top: 260, right: 70, child: _marker(Icons.local_police_rounded, AppColors.accent, 'Police')),
          Positioned(top: 360, left: 120, child: _marker(Icons.home_rounded, AppColors.success, 'Family')),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(color: AppColors.glassFill, shape: BoxShape.circle, border: Border.all(color: AppColors.glassBorder)),
                        child: const Icon(Icons.arrow_back_rounded),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text('Live Tracking', style: AppText.h3),
                  ]),
                  const Spacer(),
                  GlassCard(
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Distance Remaining', style: AppText.caption),
                              Text('2.4 km', style: AppText.h3),
                            ],
                          ),
                        ),
                        Container(width: 1, height: 36, color: AppColors.borderColor),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Estimated Arrival', style: AppText.caption),
                                Text('6 min', style: AppText.h3.copyWith(color: AppColors.success)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _marker(IconData icon, Color color, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: color, shape: BoxShape.circle, boxShadow: AppShadows.soft),
          child: Icon(icon, color: Colors.white, size: 18),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8), boxShadow: AppShadows.soft),
          child: Text(label, style: AppText.caption),
        ),
      ],
    );
  }
}
