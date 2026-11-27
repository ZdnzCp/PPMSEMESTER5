import 'package:flutter/material.dart';
import 'package:wastra_karsa/config/dependencies.dart';
import 'package:wastra_karsa/ui/core/app_theme.dart';
import 'package:wastra_karsa/ui/tiketku/tiketku_screen.dart';

// SEMENTARA: hanya untuk menguji Tahap 3. Akan diganti di Tahap 5.
void main() {
  runApp(
    AppDependencies(
      child: MaterialApp(
        title: 'WastraKarsa',
        theme: AppTheme.light,
        home: const TiketkuScreen(),
      ),
    ),
  );
}
