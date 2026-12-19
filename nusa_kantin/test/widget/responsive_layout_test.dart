import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kantin/main.dart';
import 'package:nusa_kantin/ui/core/window_size.dart';
import 'package:nusa_kantin/ui/menu/widgets/menu_detail.dart';

void setScreen(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void main() {
  test('batas WindowSize: compact, medium, expanded', () {
    expect(WindowSize.fromWidth(599), WindowSize.compact);
    expect(WindowSize.fromWidth(600), WindowSize.medium);
    expect(WindowSize.fromWidth(839), WindowSize.medium);
    expect(WindowSize.fromWidth(840), WindowSize.expanded);
  });

  testWidgets('HP: NavigationBar + ListView', (tester) async {
    setScreen(tester, const Size(400, 800));
    await tester.pumpWidget(const NusaKantinApp());

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
    expect(find.byType(ListView), findsOneWidget);
    expect(find.byType(SliverGrid), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Tablet: NavigationRail + GridView + panel detail',
      (tester) async {
    setScreen(tester, const Size(1000, 800));
    await tester.pumpWidget(const NusaKantinApp());

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
    expect(find.byType(SliverGrid), findsOneWidget);
    expect(find.byType(MenuDetail), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('HP landscape + teks 200% tidak overflow', (tester) async {
    setScreen(tester, const Size(640, 360));
    tester.platformDispatcher.textScaleFactorTestValue = 2.0;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    // Kumpulkan semua error layout lengkap dengan widget penyebabnya.
    final errors = <FlutterErrorDetails>[];
    final originalOnError = FlutterError.onError;
    FlutterError.onError = errors.add;

    await tester.pumpWidget(const NusaKantinApp());

    // Grid bersifat lazy: scroll dulu sampai item terlihat.
    await tester.scrollUntilVisible(
      find.text('Nasi Goreng Spesial'),
      200,
      scrollable: find
          .descendant(
            of: find.byType(CustomScrollView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.tap(find.text('Nasi Goreng Spesial'));
    await tester.pumpAndSettle();

    // Panel detail bisa di-scroll, pastikan tombol terlihat sebelum di-tap.
    final tambah = find.text('Tambah ke pesanan');
    await tester.ensureVisible(tambah);
    await tester.pumpAndSettle();
    await tester.tap(tambah);
    await tester.pumpAndSettle();

    final pesanan = find.text('Pesanan');
    await tester.ensureVisible(pesanan);
    await tester.pumpAndSettle();
    await tester.tap(pesanan);
    await tester.pumpAndSettle();

    FlutterError.onError = originalOnError;
    expect(find.text('Ringkasan Pesanan'), findsOneWidget);
    expect(errors.map((e) => e.toString()).join('\n----\n'), isEmpty);
  });

  testWidgets('HP portrait + teks 200% tidak overflow', (tester) async {
    setScreen(tester, const Size(360, 640));
    tester.platformDispatcher.textScaleFactorTestValue = 2.0;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await tester.pumpWidget(const NusaKantinApp());
    await tester.tap(find.byIcon(Icons.add_shopping_cart).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pesanan'));
    await tester.pumpAndSettle();

    expect(find.text('Ringkasan Pesanan'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
