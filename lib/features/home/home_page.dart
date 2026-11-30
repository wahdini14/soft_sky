import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/weather_code.dart';
import '../../data/models/city.dart';
import '../shared/day_row.dart';
import '../shared/hour_card.dart';
import '../shared/info_card.dart';
import '../shared/soft_card.dart';
import '../shared/weather_icon.dart';

/// SEMENTARA: galeri widget untuk uji tampilan. Diganti di Tahap 10.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
            AppTheme.pagePadding, 16, AppTheme.pagePadding, 110),
        children: [
          Text('Widget Gallery', style: AppTheme.title),
          Text('Uji tampilan komponen', style: AppTheme.subtitle),
          const SizedBox(height: 16),

          // Hero card
          SoftCard(
            gradient: AppColors.skyGradient,
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Text('29°', style: AppTheme.bigTemp),
                const Spacer(),
                const WeatherIcon(condition: Condition.partly, size: 110),
              ],
            ),
          ),

          // Hourly
          const SizedBox(height: 20),
          const Text('Hourly',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 10),
          const SizedBox(
            height: 132,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                spacing: 10,
                children: [
                  HourCard(time: 'Now', condition: Condition.partly, temp: 29, isNow: true),
                  HourCard(time: '14:00', condition: Condition.sunny, temp: 30),
                  HourCard(time: '15:00', condition: Condition.sunny, temp: 31),
                  HourCard(time: '16:00', condition: Condition.cloudy, temp: 28),
                  HourCard(time: '17:00', condition: Condition.rainy, temp: 26),
                ],
              ),
            ),
          ),

          // Info cards compact
          const SizedBox(height: 20),
          const Row(
            spacing: 8,
            children: [
              Expanded(child: InfoCard(compact: true, icon: Icons.water_drop_rounded, label: 'Humidity', value: '78%')),
              Expanded(child: InfoCard(compact: true, icon: Icons.air_rounded, label: 'Wind', value: '12 km/h')),
              Expanded(child: InfoCard(compact: true, icon: Icons.wb_sunny_rounded, label: 'UV Index', value: '6')),
              Expanded(child: InfoCard(compact: true, icon: Icons.thermostat_rounded, label: 'Feels Like', value: '33°')),
            ],
          ),

          // Info cards normal
          const SizedBox(height: 12),
          const Row(
            spacing: 10,
            children: [
              Expanded(child: InfoCard(icon: Icons.visibility_rounded, label: 'Visibility', value: '9.0 km')),
              Expanded(child: InfoCard(icon: Icons.speed_rounded, label: 'Air Pressure', value: '1009 hPa')),
            ],
          ),

          // 7-day
          const SizedBox(height: 20),
          const SoftCard(
            padding: EdgeInsets.symmetric(vertical: 6),
            child: Column(
              children: [
                DayRow(day: 'Mon', condition: Condition.sunny, max: 32, min: 25),
                DayRow(day: 'Tue', condition: Condition.partly, max: 31, min: 25),
                DayRow(day: 'Wed', condition: Condition.rainy, max: 28, min: 24),
              ],
            ),
          ),

          const SizedBox(height: 20),
          FilledButton(
            onPressed: () => context.push('/details',
                extra: const City('Makassar', 'Indonesia', -5.1477, 119.4327)),
            child: const Text('Buka Weather Details'),
          ),
        ],
      ),
    );
  }
}

