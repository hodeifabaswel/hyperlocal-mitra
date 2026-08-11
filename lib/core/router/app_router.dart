// lib/core/router/app_router.dart
import 'package:go_router/go_router.dart';

import '../../features/home/home_page.dart';

/// Router untuk Mitra App.
/// Route final akan ditambahkan saat fitur per-layar diimplementasikan.
final GoRouter appRouter = GoRouter(
  initialLocation: '/home',
  routes: [
    GoRoute(path: '/', redirect: (context, state) => '/home'),
    GoRoute(path: '/home', builder: (context, state) => const HomePage()),
    // TODO(sprint-5): /onboarding/verification-rejected (M-A9)
    // TODO(sprint-7): /navigation/chat/:orderId
    // TODO(sprint-8): /wallet
  ],
);
