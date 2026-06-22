import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class FakeCallScreen extends StatelessWidget {
  const FakeCallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.textPrimary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 32),
          child: Column(
            children: [
              Text('Incoming call', style: AppText.body.copyWith(color: Colors.white70)),
              const SizedBox(height: 28),
              Container(
                width: 110,
                height: 110,
                decoration: const BoxDecoration(gradient: AppColors.primaryGradient, shape: BoxShape.circle),
                child: const Icon(Icons.person_rounded, color: Colors.white, size: 54),
              ),
              const SizedBox(height: 18),
              Text('Mom', style: AppText.h1.copyWith(color: Colors.white)),
              Text('Mobile · GuardianX simulated call', style: AppText.bodySmall.copyWith(color: Colors.white60)),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _callBtn(Icons.call_end_rounded, AppColors.accent, () => Navigator.pop(context)),
                  _callBtn(Icons.call_rounded, AppColors.success, () => Navigator.pop(context)),
                ],
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _callBtn(IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle, boxShadow: AppShadows.floating),
        child: Icon(icon, color: Colors.white, size: 28),
      ),
    );
  }
}
