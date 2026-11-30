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

class SearchPage extends ConsumerStatefulWidget {
  const SearchPage({super.key});

  @override
  ConsumerState<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends ConsumerState<SearchPage> {
  late final TextEditingController _ctrl;
  bool _locating = false;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: ref.read(searchQueryProvider));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _open(City city) {
    FocusScope.of(context).unfocus();
    ref.read(recentProvider.notifier).add(city);
    context.push('/details', extra: city);
  }

  void _clear() {
    _ctrl.clear();
    ref.read(searchQueryProvider.notifier).set('');
  }

  Future<void> _useMyLocation() async {
    FocusScope.of(context).unfocus();
    setState(() => _locating = true);
    try {
      final city = await ref.read(locationServiceProvider).currentCity();
      ref.read(currentCityProvider.notifier).set(city);
      if (!mounted) return;
      context.go('/home');
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
      );
    } finally {
      if (mounted) setState(() => _locating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final query = ref.watch(searchQueryProvider).trim();
    final recent = ref.watch(recentProvider);

    return SafeArea(
      child: ListView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsets.fromLTRB(
            AppTheme.pagePadding, 8, AppTheme.pagePadding, 110),
        children: [
          Text('Find Your City', style: AppTheme.title),
          Text('Discover weather around the world', style: AppTheme.subtitle),
          const SizedBox(height: 16),

          // ---------- Search bar ----------
          SoftCard(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              children: [
                const Icon(Icons.search_rounded,
                    color: AppColors.textSecondary),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _ctrl,
                    onChanged: (v) =>
                        ref.read(searchQueryProvider.notifier).set(v),
                    textInputAction: TextInputAction.search,
                    style: const TextStyle(fontSize: 14),
                    decoration: const InputDecoration(
                      hintText: 'Search city or location...',
                      hintStyle: TextStyle(color: AppColors.textSecondary),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      filled: false,
                      contentPadding: EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
                if (_ctrl.text.isNotEmpty)
                  GestureDetector(
                    onTap: _clear,
                    child: const Icon(Icons.cancel_rounded,
                        color: AppColors.textSecondary, size: 20),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // ---------- Use my location ----------
          SoftCard(
            gradient: const LinearGradient(
              colors: [AppColors.babyBlue, AppColors.lavender],
            ),
            onTap: _locating ? null : _useMyLocation,
            child: Row(
              children: [
                _locating
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(strokeWidth: 2.5),
                      )
                    : const Icon(Icons.near_me_rounded,
                        color: AppColors.textPrimary),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Use My Current Location',
                          style: TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w700)),
                      Text('Show the weather where you are',
                          style: TextStyle(
                              fontSize: 11, color: Color(0xFF5D7288))),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // ---------- Hasil / riwayat / empty ----------
          if (query.length >= 2)
            _Results(onOpen: _open)
          else if (recent.isEmpty)
            const _EmptyState()
          else
            _Recent(cities: recent, onOpen: _open),
        ],
      ),
    );
  }
}

// ------------------------------------------------------------ Hasil
class _Results extends ConsumerWidget {
  final ValueChanged<City> onOpen;
  const _Results({required this.onOpen});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(searchResultsProvider);

    return async.when(
      loading: () => const Padding(
        padding: EdgeInsets.only(top: 40),
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => const _Message(
        title: 'Pencarian gagal',
        text: 'Periksa koneksi internet Anda.',
      ),
      data: (cities) {
        if (cities.isEmpty) {
          return const _Message(
            title: 'No results',
            text: 'Coba nama kota lain.',
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Search Results',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            for (final c in cities.take(8))
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _ResultTile(city: c, onTap: () => onOpen(c)),
              ),
          ],
        );
      },
    );
  }
}

class _ResultTile extends ConsumerWidget {
  final City city;
  final VoidCallback onTap;
  const _ResultTile({required this.city, required this.onTap});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weather = ref.watch(weatherProvider(city));

    return SoftCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          SizedBox(
            width: 40,
            height: 40,
            child: weather.maybeWhen(
              data: (w) => WeatherIcon(
                  condition: conditionFromCode(w.code), size: 40),
              orElse: () => const SizedBox.shrink(),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(city.name,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w700)),
                Text(city.country,
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.textSecondary)),
              ],
            ),
          ),
          weather.when(
            data: (w) => Text('${w.temp.round()}°',
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.w700)),
            loading: () => const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            error: (_, __) => const Text('--',
                style: TextStyle(color: AppColors.textSecondary)),
          ),
        ],
      ),
    );
  }
}

// ----------------------------------------------------------- Riwayat
class _Recent extends ConsumerWidget {
  final List<City> cities;
  final ValueChanged<City> onOpen;
  const _Recent({required this.cities, required this.onOpen});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Recent Searches',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            GestureDetector(
              onTap: () => ref.read(recentProvider.notifier).clear(),
              child: const Text('Clear all',
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.accent)),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final c in cities)
              GestureDetector(
                onTap: () => onOpen(c),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.history_rounded,
                          size: 15, color: AppColors.textSecondary),
                      const SizedBox(width: 6),
                      Text(c.name,
                          style: const TextStyle(
                              fontSize: 12, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

// ------------------------------------------------------- Empty / pesan
class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(top: 36),
      child: Column(
        children: [
          WeatherIcon(condition: Condition.cloudy, size: 110),
          SizedBox(height: 12),
          Text('Find a city to explore its weather',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          SizedBox(height: 4),
          Text('Type a city or country above',
              style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}

class _Message extends StatelessWidget {
  final String title;
  final String text;
  const _Message({required this.title, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 40),
      child: Center(
        child: Column(
          children: [
            Text(title,
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Text(text,
                style: const TextStyle(
                    fontSize: 13, color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }
}
