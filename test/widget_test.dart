import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:hello_world/screens/profile_screen.dart';

void main() {
  testWidgets('ProfileScreen menampilkan identitas dan tombol aksi',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: ProfileScreen()));

    expect(find.text('Profil Mahasiswa'), findsOneWidget);
    expect(find.text('Mohammad Adil Nurhakim'), findsOneWidget);
    expect(find.text('NIM: 25.21.1617'), findsOneWidget);
    expect(find.byIcon(Icons.edit), findsOneWidget);
  });
}