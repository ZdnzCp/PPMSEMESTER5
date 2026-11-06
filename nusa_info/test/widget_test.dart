// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:nusa_info/models/post.dart';
import 'package:nusa_info/screens/home_screen.dart';
import 'package:nusa_info/services/post_service.dart';

class _FakePostService extends PostService {
  @override
  Future<List<Post>> fetchPosts() async => [
    Post(id: 1, userId: 1, title: 'Info 1', body: 'Isi info nomor 1.'),
    Post(id: 100, userId: 1, title: 'Info 100', body: 'Isi info nomor 100.'),
    Post(id: 99, userId: 1, title: 'Info 99', body: 'Isi info nomor 99.'),
  ];

  @override
  Future<Post> createPost(Post post) async =>
      Post(id: 101, userId: post.userId, title: post.title, body: post.body);
}

void main() {
  testWidgets('created info appears in the home list', (tester) async {
    await tester.pumpWidget(
      MaterialApp(home: HomeScreen(service: _FakePostService())),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(0), 'Info baru');
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'Isi pengumuman yang cukup panjang.',
    );
    await tester.tap(find.text('Kirim'));
    await tester.pumpAndSettle();

    expect(find.text('Info baru'), findsOneWidget);
    expect(find.text('Pengumuman berhasil dibuat! ✅'), findsOneWidget);
    final displayedTitles = tester
        .widgetList<ListTile>(find.byType(ListTile))
        .map((tile) => (tile.title as Text).data)
        .toList();
    expect(displayedTitles, ['Info baru', 'Info 100', 'Info 99', 'Info 1']);
  });
}
