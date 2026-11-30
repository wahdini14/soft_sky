import 'package:material_ui/material_ui.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/weather_code.dart';
import 'weather_icon.dart';

/// Kartu satu jam di hourly forecast. isNow = true untuk jam sekarang.
class HourCard extends StatelessWidget {
  final String time;
  final Condition condition;
  final double temp;
  final bool isNow;

  const HourCard({
    super.key,
    required this.time,
    required this.condition,
    required this.temp,
    this.isNow = false,
  });

  @override
  Widget build(BuildContext context) {
    final fg = isNow ? Colors.white : AppColors.textPrimary;
    final fgSoft = isNow ? Colors.white : AppColors.textSecondary;

    return Container(
      width: 66,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        gradient: isNow ? AppColors.nowGradient : null,
        color: isNow ? null : Colors.white.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(AppTheme.radius),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(time,
              style: TextStyle(
                  fontSize: 12, fontWeight: FontWeight.w600, color: fgSoft)),
          const SizedBox(height: 8),
          WeatherIcon(condition: condition, size: 34),
          const SizedBox(height: 8),
          Text('${temp.round()}°',
              style: TextStyle(
                  fontSize: 17, fontWeight: FontWeight.w700, color: fg)),
        ],
      ),
    );
  }
}
