import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/city.dart';
import '../../providers/providers.dart';
import '../shared/gradient_background.dart';
import '../shared/placeholder_page.dart';

/// SEMENTARA. Diganti dengan halaman Details asli di Tahap 13.
class DetailsPage extends ConsumerWidget {
  final City city;
  const DetailsPage({super.key, required this.city});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isSaved = ref.watch(savedProvider).contains(city);

    return Scaffold(
      body: GradientBackground(
        child: Column(
          children: [
            SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => context.pop(),
                      icon: const Icon(Icons.arrow_back_rounded),
                    ),
                    const Spacer(),
                    IconButton(
                      tooltip: isSaved ? 'Hapus favorit' : 'Simpan favorit',
                      onPressed: () =>
                          ref.read(savedProvider.notifier).toggle(city),
                      icon: Icon(
                        isSaved
                            ? Icons.bookmark_rounded
                            : Icons.bookmark_border_rounded,
                        color: AppColors.accent,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: PlaceholderPage(
                title: city.name,
                subtitle: 'Weather Details (segera) - ${city.country}',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
