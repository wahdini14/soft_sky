import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app.dart';

void main() {
  runApp(
    ProviderScope(
      // Tampilkan error langsung, jangan retry otomatis.
      retry: (retryCount, error) => null,
      child: const SoftSkyApp(),
    ),
  );
}
