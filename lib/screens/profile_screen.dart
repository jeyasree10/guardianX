import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _darkMode = false;

  @override
  Widget build(BuildContext context) {
    return AmbientBackground(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),
          children: [
            Text('Profile', style: AppText.h1),
            const SizedBox(height: 16),
            GlassCard(
              child: Row(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: const BoxDecoration(gradient: AppColors.primaryGradient, shape: BoxShape.circle),
                    child: const Icon(Icons.person_rounded, color: Colors.white, size: 32),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Priya Nair', style: AppText.h3),
                        Text('priya.nair@email.com', style: AppText.bodySmall),
                        Text('+91 90000 11122', style: AppText.bodySmall),
                      ],
                    ),
                  ),
                  IconButton(onPressed: () {}, icon: const Icon(Icons.edit_outlined, color: AppColors.primary)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            GlassCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  _row(Icons.shield_outlined, 'Emergency Contacts', onTap: () => Navigator.pushNamed(context, '/contacts')),
                  const Divider(height: 1, color: AppColors.borderColor),
                  _row(Icons.language_rounded, 'Language', trailing: Text('English', style: AppText.bodySmall)),
                  const Divider(height: 1, color: AppColors.borderColor),
                  _row(
                    Icons.dark_mode_outlined,
                    'Dark Mode',
                    trailing: Switch(
                      value: _darkMode,
                      activeColor: AppColors.primary,
                      onChanged: (v) => setState(() => _darkMode = v),
                    ),
                  ),
                  const Divider(height: 1, color: AppColors.borderColor),
                  _row(Icons.privacy_tip_outlined, 'Privacy', onTap: () {}),
                ],
              ),
            ),
            const SizedBox(height: 16),
            GlassCard(
              child: _row(
                Icons.logout_rounded,
                'Logout',
                color: AppColors.accent,
                onTap: () => Navigator.pushReplacementNamed(context, '/login'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(IconData icon, String label, {Widget? trailing, VoidCallback? onTap, Color color = AppColors.textPrimary}) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 14),
            Expanded(child: Text(label, style: AppText.body.copyWith(color: color, fontWeight: FontWeight.w600))),
            trailing ?? (onTap != null ? const Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary) : const SizedBox()),
          ],
        ),
      ),
    );
  }
}
