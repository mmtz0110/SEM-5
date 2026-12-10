import 'package:flutter/material.dart';

import 'ui/kas/home_screen.dart';
import 'ui/kas/kas_view_model.dart';

void main() {
  runApp(const NusaKasApp());
}

class NusaKasApp extends StatefulWidget {
  const NusaKasApp({super.key});

  @override
  State<NusaKasApp> createState() => _NusaKasAppState();
}

class _NusaKasAppState extends State<NusaKasApp> {
  final KasViewModel _viewModel = KasViewModel();

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NusaKas',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: HomeScreen(viewModel: _viewModel),
    );
  }
}
