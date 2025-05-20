import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../services/database_helper.dart';

class UserProvider with ChangeNotifier {
  User? _currentUser;
  final DatabaseHelper _db = DatabaseHelper();
  final SharedPreferences? _prefs;

  UserProvider(this._prefs) {
    _loadUser();
  }

  User? get currentUser => _currentUser;

  Future<void> _loadUser() async {
    final userId = _prefs?.getString('current_user_id');
    if (userId != null) {
      _currentUser = await _db.getUser(userId);
      notifyListeners();
    }
  }

  Future<void> setUser(User user) async {
    await _db.insertUser(user);
    await _prefs?.setString('current_user_id', user.id);
    _currentUser = user;
    notifyListeners();
  }

  Future<void> updatePreferences(Map<String, bool> newPreferences) async {
    if (_currentUser == null) return;

    final updatedUser = User(
      id: _currentUser!.id,
      name: _currentUser!.name,
      faithType: _currentUser!.faithType,
      preferences: newPreferences,
    );

    await _db.insertUser(updatedUser);
    _currentUser = updatedUser;
    notifyListeners();
  }

  Future<void> updateFaithType(String newFaithType) async {
    if (_currentUser == null) return;

    final updatedUser = User(
      id: _currentUser!.id,
      name: _currentUser!.name,
      faithType: newFaithType,
      preferences: _currentUser!.preferences,
    );

    await _db.insertUser(updatedUser);
    _currentUser = updatedUser;
    notifyListeners();
  }

  bool hasPreference(String key) {
    return _currentUser?.preferences[key] ?? false;
  }

  Future<void> logout() async {
    await _prefs?.remove('current_user_id');
    _currentUser = null;
    notifyListeners();
  }

  bool get isLoggedIn => _currentUser != null;
}
