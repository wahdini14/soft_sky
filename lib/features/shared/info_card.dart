import 'package:material_ui/material_ui.dart';
import '../../core/theme/app_colors.dart';
import 'soft_card.dart';

/// Kartu info cuaca (humidity, wind, UV, dst).
/// compact = true: tersusun vertikal, untuk 4 kartu sebaris di Home.
/// compact = false: dipakai di grid 2 kolom halaman Details.
class InfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool compact;

  const InfoCard({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    if (compact) {
      return SoftCard(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: AppColors.accent, size: 22),
            const SizedBox(height: 6),
            Text(value,
                style: const TextStyle(
                    fontSize: 14, fontWeight: FontWeight.w700)),
            const SizedBox(height: 2),
            Text(label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 10.5, color: AppColors.textSecondary)),
          ],
        ),
      );
    }

    return SoftCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(label,
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.textSecondary)),
              ),
              Icon(icon, color: AppColors.accent, size: 20),
            ],
          ),
          const SizedBox(height: 6),
          Text(value,
              style: const TextStyle(
                  fontSize: 17, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
