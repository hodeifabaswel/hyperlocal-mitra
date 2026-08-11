// lib/core/fcm/deep_link_handler.dart
import 'package:app_links/app_links.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:hyperlocal_shared/services/deep_link_resolver.dart';

import '../../app_config.dart'; // kDeepLinkScheme = 'hmitra'

/// Handler deep link untuk Mitra App.
/// Scheme: hmitra:// (dari kDeepLinkScheme di app_config.dart)
///
/// Deep link yang ditangani (blueprint.md §FCM Push Notification Matrix):
/// - hmitra://home           → Verifikasi disetujui, Auto-OFFLINE (3x decline)
/// - hmitra://order/incoming → Order masuk baru
/// - hmitra://chat/{id}      → Customer kirim chat / tekan Bel
/// - hmitra://wallet         → Top-up berhasil, Order selesai (fee dipotong)
/// - hmitra://verification   → Verifikasi ditolak admin
class MitraDeepLinkHandler {
  final AppLinks _appLinks = AppLinks();
  final GoRouter _router;
  late final DeepLinkResolver _resolver;

  MitraDeepLinkHandler({required GoRouter router}) : _router = router {
    _resolver = DeepLinkResolver(
      expectedScheme: kDeepLinkScheme, // 'hmitra' dari app_config.dart
      resolvers: {
        'home': (host, segments) => const DeepLinkResult('/home'),
        'order': (host, segments) {
          // hmitra://order/incoming → Home (overlay D2 order masuk via WS)
          return const DeepLinkResult('/home');
        },
        'chat': (host, segments) {
          if (segments.isEmpty) return const DeepLinkResult('/home');
          // TODO(sprint-8): route final chat — sesuaikan saat fitur chat diimplementasikan
          return DeepLinkResult('/navigation/chat/${segments[0]}');
        },
        'wallet': (host, segments) => const DeepLinkResult('/wallet'),
        'verification': (host, segments) {
          // M-A9: Verifikasi ditolak — route final perlu konfirmasi
          // Kemungkinan: /onboarding/verification-rejected
          return const DeepLinkResult('/onboarding/verification-rejected');
        },
      },
    );
  }

  /// Inisialisasi listener OS-level deep link.
  /// Panggil sekali di main() setelah runApp.
  void init() {
    _appLinks.getInitialLink().then((uri) {
      if (uri != null) handleUri(uri);
    });
    _appLinks.uriLinkStream.listen(handleUri);
  }

  /// Public — dipanggil dari app_links stream, FcmHandler, dan alur
  /// re-login setelah silent refresh gagal (technical-strategies.md §12).
  void handleUri(Uri uri) {
    final result = _resolver.resolve(uri);
    if (!result.recognized) {
      debugPrint('[DeepLink] Mitra: tidak dikenali → $uri');
    } else {
      debugPrint('[DeepLink] Mitra: $uri → ${result.route}');
    }
    _router.go(result.route);
  }
}
