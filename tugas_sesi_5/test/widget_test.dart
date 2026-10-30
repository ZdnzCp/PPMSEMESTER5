import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusaevent_hub/data/sample_events.dart';
import 'package:nusaevent_hub/main.dart';
import 'package:nusaevent_hub/screens/event_registration_screen.dart';

void main() {
  testWidgets('aplikasi menampilkan halaman utama NusaEvent Hub', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const NusaEventHubApp());
    await tester.pumpAndSettle();

    expect(find.text('NusaEvent Hub'), findsOneWidget);
    expect(
      find.text('Generative AI untuk Produktivitas Mahasiswa'),
      findsOneWidget,
    );
    expect(find.text('Galeri & Denah'), findsOneWidget);
    expect(find.text('Tiket'), findsOneWidget);
  });

  testWidgets('formulir menolak data peserta yang wajib kosong', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: EventRegistrationScreen(event: buildSampleEvents().first),
      ),
    );

    await tester.ensureVisible(find.text('Daftar Sekarang'));
    await tester.tap(find.text('Daftar Sekarang'));
    await tester.pumpAndSettle();

    expect(find.text('Nama lengkap wajib diisi'), findsOneWidget);
    expect(find.text('NIM wajib diisi'), findsOneWidget);
    expect(find.text('Email wajib diisi'), findsOneWidget);
    expect(find.text('Nomor WhatsApp wajib diisi'), findsOneWidget);
    expect(find.text('Kamu harus menyetujui tata tertib'), findsOneWidget);
  });

  testWidgets('notifikasi pendaftaran dan pembatalan tiket menghilang', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const NusaEventHubApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Generative AI untuk Produktivitas Mahasiswa'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Daftar Sekarang'));
    await tester.pumpAndSettle();

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Nama Peserta');
    await tester.enterText(fields.at(1), '12345678');
    await tester.enterText(fields.at(2), 'peserta@example.com');
    await tester.enterText(fields.at(3), '08123456789');

    final agreement = find.text('Saya menyetujui tata tertib acara');
    await tester.ensureVisible(agreement);
    await tester.tap(agreement);

    final submit = find.text('Daftar Sekarang').last;
    await tester.ensureVisible(submit);
    await tester.tap(submit);
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    final registrationMessage = find.textContaining('Pendaftaran berhasil!');
    expect(registrationMessage, findsOneWidget);
    expect(tester.widget<SnackBar>(find.byType(SnackBar)).persist, isFalse);

    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect(registrationMessage, findsNothing);

    await tester.tap(find.byTooltip('Batalkan tiket'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ya, Batalkan'));
    await tester.pumpAndSettle();

    final cancellationMessage = find.textContaining('dibatalkan.');
    expect(cancellationMessage, findsOneWidget);
    expect(tester.widget<SnackBar>(find.byType(SnackBar)).persist, isFalse);

    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect(cancellationMessage, findsNothing);
  });
}
