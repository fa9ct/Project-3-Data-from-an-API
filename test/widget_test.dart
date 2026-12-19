import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:products_app/models/product.dart';
import 'package:products_app/pages/home_page.dart';

void main() {
  test('Product.fromJson reads title, price and thumbnail', () {
    final product = Product.fromJson({
      'title': 'Essence Mascara Lash Princess',
      'price': 9.99,
      'thumbnail': 'https://cdn.dummyjson.com/x.webp',
    });
    expect(product.title, 'Essence Mascara Lash Princess');
    expect(product.price, 9.99);
    expect(product.thumbnail, 'https://cdn.dummyjson.com/x.webp');
  });

  testWidgets('Home page shows a spinner while the list is empty',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomePage()));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
