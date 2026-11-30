import 'package:material_ui/material_ui.dart';
import '../../core/theme/app_theme.dart';

/// Halaman sementara. Akan diganti isi aslinya di tahap berikutnya.
class PlaceholderPage extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<Widget> actions;

  const PlaceholderPage({
    super.key,
    required this.title,
    required this.subtitle,
    this.actions = const [],
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
            AppTheme.pagePadding, 16, AppTheme.pagePadding, 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTheme.title),
            Text(subtitle, style: AppTheme.subtitle),
            const SizedBox(height: 24),
            ...actions,
          ],
        ),
      ),
    );
  }
}
