import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import '../../data/models/city.dart';
import '../shared/placeholder_page.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PlaceholderPage(
      title: 'Find Your City',
      subtitle: 'Discover weather around the world',
      actions: [
        FilledButton(
          onPressed: () => context.push('/details',
              extra: const City('Tokyo', 'Japan', 35.6895, 139.6917)),
          child: const Text('Buka Details (Tokyo)'),
        ),
      ],
    );
  }
}
