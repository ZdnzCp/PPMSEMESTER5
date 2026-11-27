import 'package:flutter/material.dart';

/// Tampilan loading bersama untuk semua halaman.
class LoadingView extends StatelessWidget {
  const LoadingView({super.key, this.message = 'Memuat...'});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 16),
          Text(message),
        ],
      ),
    );
  }
}
