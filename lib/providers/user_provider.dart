import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/user.dart';

class UserProvider extends ChangeNotifier {
  User _user = User(name: '', email: '');
  bool _isLoading = true;
  bool _isDarkMode = false;
  int _visitCount = 0;
  List<String> _favorites = [];
  bool _disposed = false;

  User get user => _user;
  bool get isLoading => _isLoading;
  bool get isDarkMode => _isDarkMode;
  int get visitCount => _visitCount;
  List<String> get favorites => List.unmodifiable(_favorites);

  void _safeNotifyListeners() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  // Memuat data user, tema, counter kunjungan, dan favorit dari SharedPreferences
  Future<void> loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    final name = prefs.getString('user_name') ?? '';
    final email = prefs.getString('user_email') ?? '';
    final isLoggedIn = prefs.getBool('is_logged_in') ?? false;
    final isDarkMode = prefs.getBool('is_dark_mode') ?? false;
    final visitCount = (prefs.getInt('visit_count') ?? 0) + 1;
    await prefs.setInt('visit_count', visitCount);
    final favorites = prefs.getStringList('favorites') ?? <String>[];
    _user = User(name: name, email: email, isLoggedIn: isLoggedIn);
    _isDarkMode = isDarkMode;
    _visitCount = visitCount;
    _favorites = List<String>.from(favorites);
    _isLoading = false;
    _safeNotifyListeners();
  }

  // Menyimpan data user ke SharedPreferences
  Future<void> updateUser(User newUser) async {
    _isLoading = true;
    _safeNotifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_name', newUser.name);
    await prefs.setString('user_email', newUser.email);
    await prefs.setBool('is_logged_in', newUser.isLoggedIn);
    _user = newUser;
    _isLoading = false;
    _safeNotifyListeners();
  }

  // Logout: hapus data user (kecuali email)
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user_name');
    await prefs.setBool('is_logged_in', false);
    _user = _user.copyWith(name: '', isLoggedIn: false);
    _safeNotifyListeners();
  }

  // Mengubah tema Light/Dark Mode dan menyimpannya ke SharedPreferences
  Future<void> toggleTheme() async {
    _isDarkMode = !_isDarkMode;
    _safeNotifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_dark_mode', _isDarkMode);
  }

  // Menambah item favorit dan menyimpannya ke SharedPreferences
  Future<void> addFavorite(String item) async {
    final trimmed = item.trim();
    if (trimmed.isEmpty || _favorites.contains(trimmed)) return;
    final updated = [..._favorites, trimmed];
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favorites', updated);
    _favorites = updated;
    _safeNotifyListeners();
  }

  // Menghapus item favorit dari SharedPreferences
  Future<void> removeFavorite(String item) async {
    final updated = _favorites.where((favorite) => favorite != item).toList();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favorites', updated);
    _favorites = updated;
    _safeNotifyListeners();
  }
}
