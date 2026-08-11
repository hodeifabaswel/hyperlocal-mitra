// lib/core/fcm/fcm_handler.dart
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'deep_link_handler.dart';

/// Handler FCM untuk Mitra App.
///
/// ARSITEKTUR DUA JALUR:
/// - Foreground (app terbuka): real-time di-handle via WebSocket
///   (core/ws/ — order-broadcast, chat, driver/location). FCM onMessage
///   sengaja TIDAK di-listen di sini.
/// - Background/Terminated: OS menampilkan tray notification. Saat user
///   tap → onMessageOpenedApp / getInitialMessage → deep link handler.
class FcmHandler {
  final MitraDeepLinkHandler _deepLinkHandler;
  FcmHandler(this._deepLinkHandler);

  void init() {
    // Background → user tap notifikasi → buka app
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      _handleFcmMessage(message);
    });

    // Terminated → user tap notifikasi → cold start
    FirebaseMessaging.instance.getInitialMessage().then((message) {
      if (message != null) _handleFcmMessage(message);
    });

    // Foreground: sengaja TIDAK di-listen.
    // Real-time saat app terbuka di-handle via WebSocket (core/ws/).
    // Order masuk, chat, bel — semua via WS saat mitra ONLINE.
  }

  void _handleFcmMessage(RemoteMessage message) {
    final deepLink = message.data['deep_link'] as String?;
    if (deepLink != null) {
      debugPrint('[FCM] deep_link: $deepLink');
      _deepLinkHandler.handleUri(Uri.parse(deepLink));
    }
  }
}
