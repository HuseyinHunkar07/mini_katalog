import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/main.dart';
import 'package:mini_katalog/views/anasayfa.dart';

void main() {
  testWidgets('Katalog Ana Sayfa Yuklenme Testi', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: MiniKatalogAnaSayfa(),
    ));

    expect(find.text('Mini Store'), findsOneWidget);
    
    expect(find.text('iPhone 15 Pro'), findsOneWidget);
  });
}