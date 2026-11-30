import 'package:material_ui/material_ui.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/weather_code.dart';
import 'weather_icon.dart';

/// Satu baris di forecast 7 hari.
class DayRow extends StatelessWidget {
  final String day;
  final Condition condition;
  final double max;
  final double min;

  const DayRow({
    super.key,
    required this.day,
    required this.condition,
    required this.max,
    required this.min,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          SizedBox(
            width: 48,
            child: Text(day,
                style: const TextStyle(
                    fontSize: 13, fontWeight: FontWeight.w600)),
          ),
          WeatherIcon(condition: condition, size: 30),
          const SizedBox(width: 10),
          Expanded(
            child: Text(labelOf(condition),
                style: const TextStyle(
                    fontSize: 13, color: AppColors.textSecondary)),
          ),
          Text('${max.round()}°',
              style: const TextStyle(
                  fontSize: 13, fontWeight: FontWeight.w700)),
          const SizedBox(width: 8),
          Text('${min.round()}°',
              style: const TextStyle(
                  fontSize: 13, color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}
