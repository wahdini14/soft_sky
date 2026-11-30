import 'package:material_ui/material_ui.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_theme.dart';
import 'features/shared/gradient_background.dart';

class SoftSkyApp extends StatelessWidget {
  const SoftSkyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Soft Sky',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const _ThemePreview(),
    );
  }
}

/// Layar percobaan. Akan dihapus saat router dipasang (Tahap 8).
class _ThemePreview extends StatelessWidget {
  const _ThemePreview();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppTheme.pagePadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Soft Sky', style: AppTheme.title),
                Text('Preview tema', style: AppTheme.subtitle),
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: AppColors.skyGradient,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text('29°', style: AppTheme.bigTemp),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}