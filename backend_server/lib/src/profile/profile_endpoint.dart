import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class ProfileEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  String _userId(Session s) {
    final id = s.authenticated?.userIdentifier;
    if (id == null) throw Exception('Authentication required.');
    return id;
  }

  Future<UserProfile?> getProfile(Session s) => UserProfile.db.findFirstRow(
    s,
    where: (t) => t.userId.equals(_userId(s)),
  );

  Future<UserProfile> saveProfile(
    Session s, {
    required String fullName,
    required String email,
    String? phone,
    String? profileImageUrl,
  }) async {
    final uid = _userId(s);
    final old = await UserProfile.db.findFirstRow(
      s,
      where: (t) => t.userId.equals(uid),
    );
    if (old == null) {
      return UserProfile.db.insertRow(
        s,
        UserProfile(
          userId: uid,
          fullName: fullName,
          email: email,
          phone: phone,
          profileImageUrl: profileImageUrl,
          role: 'user',
          blocked: false,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      );
    }
    old.fullName = fullName;
    old.email = email;
    old.phone = phone;
    old.profileImageUrl = profileImageUrl;
    old.updatedAt = DateTime.now();
    return UserProfile.db.updateRow(s, old);
  }

  Future<void> saveFcmToken(Session s, String fcmToken) async {
    final uid = _userId(s);

    final profile = await UserProfile.db.findFirstRow(
      s,
      where: (t) => t.userId.equals(uid),
    );

    if (profile == null) {
      throw Exception('User profile not found.');
    }

    final cleanToken = fcmToken.trim();
    if (cleanToken.isEmpty) {
      throw Exception('FCM token cannot be empty.');
    }

    profile.fcmToken = cleanToken;
    profile.updatedAt = DateTime.now();

    await UserProfile.db.updateRow(s, profile);
  }

}
