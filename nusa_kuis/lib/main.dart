import 'package:material_ui/material_ui.dart';

import 'ui/kategori/kategori_screen.dart';

void main() {
  runApp(const NusaKuisApp());
}

/// Aplikasi NusaKuis: kuis pengetahuan kampus Universitas Nusa Putra.
class NusaKuisApp extends StatelessWidget {
  const NusaKuisApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme skema = ColorScheme.fromSeed(
      seedColor: const Color(0xFF1D4ED8),
    );

    return MaterialApp(
      title: 'NusaKuis',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: skema,
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF5F7FB),
          surfaceTintColor: Colors.transparent,
          centerTitle: false,
          titleTextStyle: TextStyle(
            color: Color(0xFF0F172A),
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
          iconTheme: IconThemeData(color: Color(0xFF0F172A)),
        ),
      ),
      home: const KategoriScreen(),
    );
  }
}
