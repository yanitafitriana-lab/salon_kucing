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
}
