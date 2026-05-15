import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:salon_kucing/main.dart';

void main() {
  testWidgets('renders Paws & Glow reservation home', (tester) async {
    await tester.pumpWidget(const SalonKucingApp());

    expect(find.text('Paws & Glow'), findsOneWidget);
    expect(find.text('Paket favorit'), findsOneWidget);
    expect(find.text('Full Grooming Spa'), findsWidgets);
    expect(find.byIcon(Icons.pets_rounded), findsWidgets);
  });

  testWidgets('booking button opens reservation sheet', (tester) async {
    await tester.pumpWidget(const SalonKucingApp());

    await tester.tap(find.widgetWithText(FilledButton, 'Booking'));
    await tester.pumpAndSettle();

    expect(find.text('Buat Reservasi'), findsOneWidget);
    expect(find.text('Konfirmasi Booking'), findsOneWidget);
  });

  testWidgets('profile add cat dialog can save a new cat', (tester) async {
    await tester.pumpWidget(const SalonKucingApp());

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(
      find.widgetWithText(FilledButton, 'Tambah Data Kucing'),
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Tambah Data Kucing'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(0), 'Luna');
    await tester.enterText(find.byType(TextField).at(1), 'Persian');
    await tester.enterText(find.byType(TextField).at(2), '3 tahun, tenang.');
    await tester.tap(find.widgetWithText(FilledButton, 'Simpan'));
    await tester.pumpAndSettle();

    expect(find.text('Luna'), findsOneWidget);
  });
}
