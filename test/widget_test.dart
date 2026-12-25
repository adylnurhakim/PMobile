import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:hello_world/models/user.dart';
import 'package:hello_world/providers/user_provider.dart';

void main() {
  test('User.fromJson memetakan data API', () {
    final user = User.fromJson({
      'id': 1,
      'name': 'Adil',
      'username': 'adil',
      'email': 'adil@example.com',
      'phone': '0812',
      'website': 'example.com',
      'company': {'name': 'Amikom'},
    });

    expect(user.id, 1);
    expect(user.name, 'Adil');
    expect(user.email, 'adil@example.com');
    expect(user.companyName, 'Amikom');
    expect(user.isLoggedIn, false);
    expect(user.initial, 'A');
  });

  test('User.copyWith hanya mengubah field yang diberikan', () {
    final user = User(name: 'Lama', email: 'lama@example.com');
    final updated = user.copyWith(name: 'Baru', isLoggedIn: true);

    expect(updated.name, 'Baru');
    expect(updated.email, 'lama@example.com');
    expect(updated.isLoggedIn, true);
  });

  test('UserProvider memuat dan menyimpan data user', () async {
    SharedPreferences.setMockInitialValues({
      'user_name': 'Adil',
      'user_email': 'adil@example.com',
      'is_logged_in': true,
      'is_dark_mode': true,
    });

    final provider = UserProvider();
    await provider.loadUser();

    expect(provider.isLoading, false);
    expect(provider.user.name, 'Adil');
    expect(provider.user.email, 'adil@example.com');
    expect(provider.user.isLoggedIn, true);
    expect(provider.isDarkMode, true);
    expect(provider.visitCount, 1);
  });
}
