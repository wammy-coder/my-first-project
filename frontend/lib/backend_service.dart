import 'package:flutter/foundation.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';
import 'package:tourvia_backend_client/tourvia_backend_client.dart' as tv;

class BackendTourData {
  final int id;
  final String title;
  final String location;
  final double price;
  final String category;

  const BackendTourData({
    required this.id,
    required this.title,
    required this.location,
    required this.price,
    required this.category,
  });
}

class BackendService {
  BackendService._();

  static String get _serverUrl {
    if (kIsWeb) {
      return 'http://localhost:8080/';
    }

    if (defaultTargetPlatform == TargetPlatform.android) {
      return 'http://localhost:8080/';
    }

    return 'http://localhost:8080/';
  }

  static final tv.Client client = tv.Client(
    _serverUrl,
  )
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = FlutterAuthSessionManager();

  static Future<void> initializeAuth() async {
    try {
      await client.auth.initialize();
    } catch (_) {
      // Keep the app usable when the server is temporarily unavailable.
    }
  }

  static bool get isAuthenticated => client.auth.isAuthenticated;

  static Future<void> signOut() async {
    await client.auth.signOutDevice();
  }

  static Future<void> saveFcmToken(String? token) async {
    if (!isAuthenticated || token == null || token.trim().isEmpty) {
      return;
    }

    try {
      await client.profile.saveFcmToken(token.trim());
      debugPrint('TOURVIA FCM TOKEN SAVED TO BACKEND');
    } catch (error) {
      debugPrint('TOURVIA FCM TOKEN SAVE ERROR: $error');
    }
  }

  static Future<List<BackendTourData>> getTours() async {
    final tours = await client.tour.getAllTours();

    return tours
        .where((tour) => tour.id != null)
        .map(
          (tour) => BackendTourData(
            id: tour.id!,
            title: tour.title,
            location: tour.location,
            price: tour.price,
            category: tour.category,
          ),
        )
        .toList();
  }

  static Future<tv.UserProfile?> ensureProfile({
    String? fullName,
    required String email,
    String? phone,
  }) async {
    final existing = await client.profile.getProfile();

    if (existing != null) {
      return existing;
    }

    return client.profile.saveProfile(
      fullName: (fullName == null || fullName.trim().isEmpty)
          ? email.split('@').first
          : fullName.trim(),
      email: email.trim(),
      phone: phone,
      profileImageUrl: null,
    );
  }
}
