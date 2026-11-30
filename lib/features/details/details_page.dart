import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import '../../data/models/city.dart';
import '../shared/gradient_background.dart';
import '../shared/placeholder_page.dart';

/// Berada di luar shell, jadi tanpa bottom navigation.
class DetailsPage extends StatelessWidget {
  final City city;
  const DetailsPage({super.key, required this.city});

  @override
  Widget build(BuildContext context) {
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
