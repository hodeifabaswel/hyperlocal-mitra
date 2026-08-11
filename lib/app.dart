// lib/app.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/router/app_router.dart';

class HyperlocalMitraApp extends ConsumerWidget {
  const HyperlocalMitraApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'Hyperlocal Mitra',
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter,
    );
  }
}
