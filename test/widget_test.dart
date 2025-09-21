// This is a basic Flutter widget test.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_ecommerce/main.dart';

void main() {
  testWidgets('App loads without crashing', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp()); // const kaldırıldı
    
    // Verify that the app title appears
    expect(find.text('Mini E-Ticaret'), findsOneWidget);
    
    // Verify that we have some UI elements
    expect(find.byType(AppBar), findsOneWidget);
  });
}