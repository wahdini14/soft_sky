import 'package:material_ui/material_ui.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

class SoftSkyApp extends StatelessWidget {
  const SoftSkyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Soft Sky',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: router,
    );
  }
}
