import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/weather_code.dart';
import '../../data/models/city.dart';
import '../../providers/providers.dart';
import '../shared/soft_card.dart';
import '../shared/weather_icon.dart';

/// Tiga gradient pastel yang dipakai bergantian untuk kartu kota.
const _gradients = [
  LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.skyBlue, AppColors.babyBlue],
  ),
  LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.softPink, AppColors.lavender],
  ),
  LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.skyBlue, AppColors.softPink],
  ),
];

class SavedPage extends ConsumerWidget {
  const SavedPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final saved = ref.watch(savedProvider);

    void remove(City city) {
      ref.read(savedProvider.notifier).toggle(city);
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text('${city.name} dihapus dari favorit'),
            action: SnackBarAction(
              label: 'Undo',
              onPressed: () => ref.read(savedProvider.notifier).toggle(city),
            ),
          ),
        );
    }

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
            AppTheme.pagePadding, 8, AppTheme.pagePadding, 110),
        children: [
          Text('Saved Locations', style: AppTheme.title),
          Text('Your favorite places, all in one place',
              style: AppTheme.subtitle),
          const SizedBox(height: 18),
          if (saved.isEmpty)
            const _EmptyState()
          else ...[
            for (var i = 0; i < saved.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _CityCard(
                  city: saved[i],
                  gradient: _gradients[i % _gradients.length],
                  onRemove: () => remove(saved[i]),
                ),
              ),
            _AddButton(onTap: () => context.go('/search')),
          ],
        ],
      ),
    );
  }
}

// -------------------------------------------------------- Kartu kota
class _CityCard extends ConsumerWidget {
  final City city;
  final Gradient gradient;
  final VoidCallback onRemove;

  const _CityCard({
    required this.city,
    required this.gradient,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(weatherProvider(city));

    return SoftCard(
      gradient: gradient,
      padding: const EdgeInsets.fromLTRB(18, 16, 10, 16),
      onTap: () => context.push('/details', extra: city),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(city.name,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontSize: 17, fontWeight: FontWeight.w700)),
                Text(city.country.isEmpty ? 'Current location' : city.country,
                    style: const TextStyle(
                        fontSize: 12, color: Color(0xFF5D7288))),
                const SizedBox(height: 6),
                ...async.when(
                  data: (w) => [
                    Text('${w.temp.round()}°',
                        style: const TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.w800,
                          height: 1.1,
                          color: Colors.white,
                          shadows: [
                            Shadow(
                              color: Color(0x665B8FD4),
                              blurRadius: 8,
                              offset: Offset(0, 2),
                            ),
                          ],
                        )),
                    Text(labelOf(conditionFromCode(w.code)),
                        style: const TextStyle(
                            fontSize: 13, fontWeight: FontWeight.w600)),
                    Text('H ${w.high.round()}°  ·  L ${w.low.round()}°',
                        style: const TextStyle(
                            fontSize: 12, color: Color(0xFF5D7288))),
                  ],
                  loading: () => const [
                    SizedBox(height: 8),
                    SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2.5),
                    ),
                  ],
                  error: (_, __) => const [
                    Text('--°',
                        style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w800,
                            color: Colors.white)),
                    Text('Gagal memuat',
                        style: TextStyle(
                            fontSize: 12, color: Color(0xFF5D7288))),
                  ],
                ),
              ],
            ),
          ),
          Column(
            children: [
              IconButton(
                tooltip: 'Hapus dari favorit',
                onPressed: onRemove,
                icon: const Icon(Icons.bookmark_rounded,
                    color: AppColors.accent),
              ),
              async.maybeWhen(
                data: (w) => WeatherIcon(
                    condition: conditionFromCode(w.code), size: 78),
                orElse: () => const SizedBox(width: 78, height: 78),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ----------------------------------------------------- Tombol tambah
class _AddButton extends StatelessWidget {
  final VoidCallback onTap;
  const _AddButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.4),
          borderRadius: BorderRadius.circular(AppTheme.radius),
          border: Border.all(color: AppColors.babyBlue, width: 2),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_rounded, color: AppColors.accent),
            SizedBox(width: 6),
            Text('Add Location',
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.accent)),
          ],
        ),
      ),
    );
  }
}

// ------------------------------------------------------- Empty state
class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 40),
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              const WeatherIcon(condition: Condition.cloudy, size: 120),
              Positioned(
                top: -4,
                right: -14,
                child: Icon(Icons.star_rounded,
                    size: 26, color: AppColors.lavender.withValues(alpha: 1)),
              ),
              const Positioned(
                bottom: 10,
                left: -18,
                child: Icon(Icons.star_rounded,
                    size: 16, color: AppColors.babyBlue),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text('No saved locations yet',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          const Text(
            'Tap the bookmark icon on any city\nto keep it here for quick access.',
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 13, height: 1.4, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: () => context.go('/search'),
            icon: const Icon(Icons.add_rounded),
            label: const Text('Add Location'),
          ),
        ],
      ),
    );
  }
}
