import 'package:flutter/material.dart';
import 'package:wastra_karsa/ui/core/app_theme.dart';
import 'package:wastra_karsa/ui/shell/app_shell.dart';

/// Widget akar aplikasi: tema + halaman utama.
class WastraKarsaApp extends StatelessWidget {
  const WastraKarsaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WastraKarsa',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const AppShell(),
    );
  }
}
