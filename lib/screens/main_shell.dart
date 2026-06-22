import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/sos_button.dart';
import 'home_screen.dart';
import 'journey_screen.dart';
import 'evidence_screen.dart';
import 'profile_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  final _tabs = const [
    HomeScreen(),
    JourneyScreen(),
    EvidenceScreen(),
    ProfileScreen(),
  ];

  void _activateSos() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => _SosConfirmSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: IndexedStack(index: _index, children: _tabs),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: _index == 0
          ? Padding(
              padding: const EdgeInsets.only(bottom: 70),
              child: SizedBox(
                width: 72,
                height: 72,
                child: FloatingActionButton(
                  backgroundColor: AppColors.accent,
                  shape: const CircleBorder(),
                  elevation: 8,
                  onPressed: _activateSos,
                  child: const Icon(Icons.shield_rounded, color: Colors.white, size: 30),
                ),
              ),
            )
          : null,
      bottomNavigationBar: GxBottomNav(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
      ),
    );
  }
}

class _SosConfirmSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.sheet),
        boxShadow: AppShadows.floating,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 44, height: 5, decoration: BoxDecoration(color: AppColors.borderColor, borderRadius: BorderRadius.circular(8))),
          const SizedBox(height: 22),
          SosButton(size: 110, onActivate: () {}),
          const SizedBox(height: 22),
          Text('Send Emergency Alert?', style: AppText.h3),
          const SizedBox(height: 6),
          Text(
            'Your live location, audio, and emergency contacts will be notified instantly.',
            textAlign: TextAlign.center,
            style: AppText.bodySmall,
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: DecoratedBox(
              decoration: BoxDecoration(gradient: AppColors.sosGradient, borderRadius: BorderRadius.circular(AppRadius.pill)),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.transparent, shadowColor: Colors.transparent),
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/notifications');
                },
                child: const Text('Confirm SOS'),
              ),
            ),
          ),
          const SizedBox(height: 8),
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel', style: AppText.body.copyWith(color: AppColors.textSecondary))),
        ],
      ),
    );
  }
}
