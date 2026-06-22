import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import '../models/demo_data.dart';

class EvidenceScreen extends StatefulWidget {
  const EvidenceScreen({super.key});

  @override
  State<EvidenceScreen> createState() => _EvidenceScreenState();
}

class _EvidenceScreenState extends State<EvidenceScreen> {
  String _filter = 'all';

  IconData _iconFor(String type) {
    switch (type) {
      case 'audio':
        return Icons.graphic_eq_rounded;
      case 'video':
        return Icons.videocam_rounded;
      default:
        return Icons.image_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = DemoData.evidence.where((e) => _filter == 'all' || e.type == _filter).toList();

    return AmbientBackground(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 110),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Evidence Vault', style: AppText.h1),
              Text('Securely stored & auto-synced to cloud', style: AppText.bodySmall),
              const SizedBox(height: 16),
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search evidence...',
                  prefixIcon: const Icon(Icons.search_rounded, color: AppColors.textSecondary),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 38,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _filterChip('all', 'All'),
                    _filterChip('audio', 'Audio'),
                    _filterChip('video', 'Video'),
                    _filterChip('image', 'Images'),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Expanded(
                child: GridView.builder(
                  itemCount: items.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    childAspectRatio: 0.95,
                  ),
                  itemBuilder: (context, i) {
                    final e = items[i];
                    return GlassCard(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  gradient: AppColors.primaryGradient,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(_iconFor(e.type), color: Colors.white, size: 18),
                              ),
                              Icon(
                                e.uploaded ? Icons.cloud_done_rounded : Icons.cloud_upload_rounded,
                                size: 18,
                                color: e.uploaded ? AppColors.success : AppColors.warning,
                              ),
                            ],
                          ),
                          const Spacer(),
                          Text(e.title, style: AppText.body.copyWith(fontWeight: FontWeight.w600), maxLines: 2),
                          const SizedBox(height: 4),
                          Text(e.date, style: AppText.caption),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              _miniIcon(Icons.download_rounded),
                              const SizedBox(width: 8),
                              _miniIcon(Icons.delete_outline_rounded),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _filterChip(String value, String label) {
    final selected = _filter == value;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label, style: AppText.bodySmall.copyWith(color: selected ? Colors.white : AppColors.textPrimary)),
        selected: selected,
        selectedColor: AppColors.primary,
        backgroundColor: AppColors.glassFill,
        side: const BorderSide(color: AppColors.borderColor),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.pill)),
        onSelected: (_) => setState(() => _filter = value),
      ),
    );
  }

  Widget _miniIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Icon(icon, size: 15, color: AppColors.textSecondary),
    );
  }
}
