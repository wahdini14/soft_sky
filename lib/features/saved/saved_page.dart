import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import '../../data/models/city.dart';
import '../shared/placeholder_page.dart';

class SavedPage extends StatelessWidget {
  const SavedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PlaceholderPage(
      title: 'Saved Locations',
      subtitle: 'Your favorite places, all in one place',
      actions: [
        FilledButton(
          onPressed: () => context.push('/details',
              extra: const City('Istanbul', 'Türkiye', 41.0082, 28.9784)),
          child: const Text('Buka Details (Istanbul)'),
        ),
        const SizedBox(height: 12),
        OutlinedButton(
          onPressed: () => context.go('/search'),
          child: const Text('+ Add Location'),
        ),
      ],
    );
  }
}
