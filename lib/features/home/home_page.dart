import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import '../../data/models/city.dart';
import '../shared/placeholder_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return PlaceholderPage(
      title: 'Home',
      subtitle: 'Weather overview (segera)',
      actions: [
        FilledButton(
          onPressed: () => context.push('/details',
              extra: const City('Makassar', 'Indonesia', -5.1477, 119.4327)),
          child: const Text('Buka Weather Details'),
        ),
        const SizedBox(height: 12),
        OutlinedButton(
          onPressed: () => context.go('/search'),
          child: const Text('Ke Search'),
        ),
      ],
    );
  }
}
