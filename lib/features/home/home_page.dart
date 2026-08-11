// lib/features/home/home_page.dart
import 'package:flutter/material.dart';

import '../../core/fcm/fcm_token_debug.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hyperlocal Mitra')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Home Mitra'),
            const SizedBox(height: 8),
            const Text('Status: OFFLINE', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 16),
            // Tombol debug — hanya muncul di debug build (di-guard di dalam fungsi)
            ElevatedButton(
              onPressed: () => FcmTokenDebug.showTokenDialog(context),
              child: const Text('Lihat FCM Token'),
            ),
          ],
        ),
      ),
    );
  }
}
