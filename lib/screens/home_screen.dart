import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import '../widgets/sos_button.dart';
import '../models/demo_data.dart';
import '../services/speech_service.dart';
import '../services/sos_service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AmbientBackground(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 140),
          children: [
            _TopBar(),
            const SizedBox(height: 18),
            _StatusCard(),
            const SizedBox(height: 28),
            Center(child: SosButton(onActivate: () {
              Navigator.pushNamed(context, '/notifications');
            })),
            const SizedBox(height: 28),
            Text('Quick Actions', style: AppText.h3),
            const SizedBox(height: 12),
            _QuickActionsGrid(),
            const SizedBox(height: 20),
            _LiveTrackingCard(),
            const SizedBox(height: 20),
            _RecentActivityCard(),
          ],
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Good Evening,', style: AppText.bodySmall),
              Text('${DemoData.userName} 👋', style: AppText.h1),
            ],
          ),
        ),
        GestureDetector(
          onTap: () => Navigator.pushNamed(context, '/notifications'),
          child: Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: AppColors.glassFill,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.glassBorder),
              boxShadow: AppShadows.soft,
            ),
            child: const Icon(Icons.notifications_none_rounded,
                color: AppColors.textPrimary),
          ),
        ),
      ],
    );
  }
}

class _StatusCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Text('Current Status', style: AppText.bodySmall),
                ]),
                const SizedBox(height: 6),
                const StatusChip(
                    label: 'Safe',
                    color: AppColors.success,
                    icon: Icons.check_circle_rounded),
                const SizedBox(height: 14),
                Row(children: [
                  const Icon(Icons.location_on_rounded,
                      size: 16, color: AppColors.primary),
                  const SizedBox(width: 4),
                  Expanded(
                      child: Text('Mumbai, Maharashtra',
                          style: AppText.bodySmall)),
                ]),
              ],
            ),
          ),
          Column(
            children: [
              _miniStat(Icons.battery_charging_full_rounded, '82%'),
              const SizedBox(height: 10),
              _miniStat(Icons.signal_cellular_alt_rounded, '4G'),
              const SizedBox(height: 10),
              _miniStat(Icons.gps_fixed_rounded, 'Strong'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _miniStat(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppColors.secondary),
        const SizedBox(width: 6),
        Text(label, style: AppText.caption),
      ],
    );
  }
}

class _QuickActionsGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final actions = [
      (icon: Icons.mic_rounded, label: 'Voice SOS', route: '/voice-sos'),
      (
        icon: Icons.power_settings_new_rounded,
        label: 'Power Button SOS',
        route: null
      ),
      (icon: Icons.call_rounded, label: 'Fake Call', route: '/fake-call'),
      (
        icon: Icons.shield_moon_rounded,
        label: 'Emergency Tips',
        route: '/emergency-tips'
      ),
    ];
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 14,
      crossAxisSpacing: 14,
      childAspectRatio: 1.3,
      children: actions.map((a) {
        return GlassCard(
          onTap: a.route == null
              ? null
              : () => Navigator.pushNamed(context, a.route!),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(14)),
                child: Icon(a.icon, color: Colors.white, size: 20),
              ),
              Text(a.label,
                  style: AppText.body.copyWith(fontWeight: FontWeight.w600)),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class _LiveTrackingCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: () => Navigator.pushNamed(context, '/live-tracking'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Text('Live Tracking', style: AppText.h3),
            const Spacer(),
            const StatusChip(
                label: 'Tracking',
                color: AppColors.primary,
                icon: Icons.radar_rounded),
          ]),
          const SizedBox(height: 12),
          Container(
            height: 110,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(
              child: Icon(Icons.map_rounded, color: Colors.white, size: 36),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _kv('Destination', 'Bandra West')),
              Expanded(child: _kv('ETA', '12 min')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _kv(String k, String v) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(k, style: AppText.caption),
        Text(v, style: AppText.body.copyWith(fontWeight: FontWeight.w600)),
      ],
    );
  }
}

class _RecentActivityCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Recent Activity', style: AppText.h3),
          const SizedBox(height: 10),
          ...DemoData.activity.map((a) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    Text(a.icon, style: const TextStyle(fontSize: 20)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(a.title,
                              style: AppText.body
                                  .copyWith(fontWeight: FontWeight.w600)),
                          Text(a.subtitle, style: AppText.caption),
                        ],
                      ),
                    ),
                    Text(a.time, style: AppText.caption),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
