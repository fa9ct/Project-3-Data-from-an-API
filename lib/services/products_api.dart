import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product.dart';

// One GET request: http.get -> jsonDecode -> a list of Product.
Future<List<Product>> getProducts() async {
  final response = await http.get(Uri.parse('https://dummyjson.com/products'));

  final List<Product> products = [];

  // 200 means the request worked. If not, return the empty list.
  if (response.statusCode != 200) {
    return products;
  }

  // The answer starts with { so it is a map. The list is under 'products'.
  final decodedData = jsonDecode(response.body);

  for (var item in decodedData['products']) {
    products.add(Product.fromJson(item));
  }
  return products;
}
