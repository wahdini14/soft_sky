import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/weather_code.dart';
import '../../data/models/city.dart';
import '../../data/models/weather.dart';
import '../../providers/providers.dart';
import '../shared/day_row.dart';
import '../shared/hour_card.dart';
import '../shared/info_card.dart';
import '../shared/soft_card.dart';
import '../shared/weather_icon.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final city = ref.watch(currentCityProvider);
    final async = ref.watch(weatherProvider(city));

    Future<void> refresh() async {
      ref.invalidate(weatherProvider(city));
      try {
        await ref.read(weatherProvider(city).future);
      } catch (_) {}
    }

    final body = async.when(
      data: (w) => _Content(weather: w),
      loading: () => const Padding(
        padding: EdgeInsets.only(top: 140),
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => _ErrorView(
        onRetry: () => ref.invalidate(weatherProvider(city)),
      ),
    );

    return SafeArea(
      child: RefreshIndicator(
        onRefresh: refresh,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(
              AppTheme.pagePadding, 8, AppTheme.pagePadding, 110),
          children: [
            _Header(city: city),
            const SizedBox(height: 16),
            body,
            const SizedBox(height: 24),
            const Center(
              child: Text(
                'Weather data by Open-Meteo.com',
                style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------- Header
class _Header extends StatelessWidget {
  final City city;
  const _Header({required this.city});

  @override
  Widget build(BuildContext context) {
    final place =
        city.country.isEmpty ? city.name : '${city.name}, ${city.country}';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.cloud_rounded, color: AppColors.accent, size: 22),
            const SizedBox(width: 6),
            const Text('Soft Sky',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColors.accent)),
            const Spacer(),
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(Icons.notifications_none_rounded,
                  color: AppColors.textPrimary, size: 22),
            ),
          ],
        ),
        const SizedBox(height: 16),
        GestureDetector(
          onTap: () => context.go('/search'),
          child: Row(
            children: [
              const Icon(Icons.location_on_rounded,
                  color: AppColors.accent, size: 18),
              const SizedBox(width: 4),
              Flexible(
                child: Text(place,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w700)),
              ),
              const Icon(Icons.keyboard_arrow_down_rounded,
                  color: AppColors.textSecondary, size: 20),
            ],
          ),
        ),
        const SizedBox(height: 2),
        Text(DateFormat('EEEE, d MMMM').format(DateTime.now()),
            style: AppTheme.subtitle),
      ],
    );
  }
}

// --------------------------------------------------------------- Konten
class _Content extends StatelessWidget {
  final Weather weather;
  const _Content({required this.weather});

  @override
  Widget build(BuildContext context) {
    final w = weather;
    final cond = conditionFromCode(w.code);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ---------- Hero ----------
        SoftCard(
          gradient: AppColors.skyGradient,
          padding: const EdgeInsets.fromLTRB(20, 20, 8, 20),
          onTap: () => context.push('/details', extra: w.city),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${w.temp.round()}°', style: AppTheme.bigTemp),
                    const SizedBox(height: 8),
                    Text(labelOf(cond),
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 2),
                    Text('H: ${w.high.round()}°   L: ${w.low.round()}°',
                        style: const TextStyle(
                            fontSize: 13, color: Color(0xFF4F6882))),
                  ],
                ),
              ),
              WeatherIcon(condition: cond, size: 120),
            ],
          ),
        ),

        // ---------- Hourly ----------
        _SectionTitle(
          title: 'Today',
          action: 'Details',
          onAction: () => context.push('/details', extra: w.city),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            spacing: 10,
            children: [
              for (var i = 0; i < w.hours.length; i++)
                HourCard(
                  time: i == 0 ? 'Now' : DateFormat('HH:mm').format(w.hours[i].time),
                  condition: conditionFromCode(w.hours[i].code),
                  temp: w.hours[i].temp,
                  isNow: i == 0,
                ),
            ],
          ),
        ),

        // ---------- Today's details ----------
        const _SectionTitle(title: "Today's Details"),
        Row(
          spacing: 8,
          children: [
            Expanded(
              child: InfoCard(
                compact: true,
                icon: Icons.water_drop_rounded,
                label: 'Humidity',
                value: '${w.humidity}%',
              ),
            ),
            Expanded(
              child: InfoCard(
                compact: true,
                icon: Icons.air_rounded,
                label: 'Wind',
                value: '${w.windSpeed.round()} km/h',
              ),
            ),
            Expanded(
              child: InfoCard(
                compact: true,
                icon: Icons.wb_sunny_rounded,
                label: 'UV Index',
                value: w.uv.round().toString(),
              ),
            ),
            Expanded(
              child: InfoCard(
                compact: true,
                icon: Icons.thermostat_rounded,
                label: 'Feels Like',
                value: '${w.feelsLike.round()}°',
              ),
            ),
          ],
        ),

        // ---------- 7 hari ----------
        const _SectionTitle(title: '7-Day Forecast'),
        SoftCard(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            children: [
              for (var i = 0; i < w.days.length; i++)
                DayRow(
                  day: i == 0 ? 'Today' : DateFormat('EEE').format(w.days[i].date),
                  condition: conditionFromCode(w.days[i].code),
                  max: w.days[i].max,
                  min: w.days[i].min,
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final String? action;
  final VoidCallback? onAction;
  const _SectionTitle({required this.title, this.action, this.onAction});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 22, bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          if (action != null)
            GestureDetector(
              onTap: onAction,
              child: Text('$action →',
                  style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.accent)),
            ),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final VoidCallback onRetry;
  const _ErrorView({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 80),
      child: Column(
        children: [
          const WeatherIcon(condition: Condition.cloudy, size: 90),
          const SizedBox(height: 12),
          const Text('Cuaca belum bisa dimuat',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          const Text('Periksa koneksi internet Anda.',
              style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
          const SizedBox(height: 16),
          FilledButton(onPressed: onRetry, child: const Text('Coba lagi')),
        ],
      ),
    );
  }
}
