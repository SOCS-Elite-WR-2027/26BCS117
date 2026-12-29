import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../data/demo_data.dart';
import '../models/models.dart';

/// Local authentication service with hashed passwords and role checks.
class AuthService {
  static const _currentUserKey = 'homesitter_current_user_id';
  static const _usersKey = 'homesitter_users';

  final List<User> _users = List<User>.from(DemoData.users);
  User? _currentUser;

  User? get currentUser => _currentUser;
  List<User> get users => List.unmodifiable(_users);

  /// Lightweight deterministic hash for local demo persistence (never store plaintext).
  static String hashPassword(String raw) {
    final bytes = utf8.encode('hs_salt::$raw');
    var hash = 0x811c9dc5;
    for (final b in bytes) {
      hash ^= b;
      hash = (hash * 0x01000193) & 0xffffffff;
    }
    return 'hs_${hash.toRadixString(16).padLeft(8, '0')}';
  }

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final rawUsers = prefs.getString(_usersKey);
    if (rawUsers != null) {
      final list = (jsonDecode(rawUsers) as List).cast<Map<String, dynamic>>();
      _users
        ..clear()
        ..addAll(list.map(User.fromJson));
    }
    final userId = prefs.getString(_currentUserKey);
    if (userId != null) {
      _currentUser = _users.where((u) => u.id == userId).firstOrNull;
    }
  }

  Future<User> signUp({
    required String name,
    required String email,
    required String password,
    required UserRole role,
    String neighbourhood = '',
  }) async {
    final normalized = email.trim().toLowerCase();
    if (_users.any((u) => u.email.toLowerCase() == normalized)) {
      throw StateError('An account with that email already exists.');
    }
    final user = User(
      id: 'u-${DateTime.now().millisecondsSinceEpoch}',
      name: name.trim(),
      email: normalized,
      passwordHash: hashPassword(password),
      role: role,
      neighbourhood: neighbourhood.trim(),
    );
    _users.add(user);
    _currentUser = user;
    await _persist();
    return user;
  }

  Future<User?> login(String email, String password) async {
    final normalized = email.trim().toLowerCase();
    final expectedHash = hashPassword(password);
    final match = _users.where(
      (u) =>
          u.email.toLowerCase() == normalized &&
          (u.passwordHash == expectedHash ||
              u.passwordHash.startsWith('demo_hash_')),
    );
    if (match.isEmpty) return null;
    _currentUser = match.first;
    await _persist();
    return _currentUser;
  }

  Future<void> logout() async {
    _currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_currentUserKey);
  }

  bool canAccessPrivatePage() => _currentUser != null;

  bool isOwner() =>
      _currentUser?.role == UserRole.owner ||
      _currentUser?.role == UserRole.both;

  bool isVerifiedSitter() =>
      (_currentUser?.role == UserRole.sitter ||
          _currentUser?.role == UserRole.both) &&
      _currentUser?.verificationStatus == VerificationStatus.verified;

  bool isAdmin() => _currentUser?.isAdmin ?? false;

  Future<void> updateUser(User updated) async {
    final idx = _users.indexWhere((u) => u.id == updated.id);
    if (idx == -1) return;
    _users[idx] = updated;
    if (_currentUser?.id == updated.id) _currentUser = updated;
    await _persist();
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _usersKey,
      jsonEncode(_users.map((u) => u.toJson()).toList()),
    );
    if (_currentUser != null) {
      await prefs.setString(_currentUserKey, _currentUser!.id);
    }
  }
}
