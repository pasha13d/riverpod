import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/product.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'products_provider.g.dart';

const List<Product> allProducts = [
  Product(id: '1', title: "Groovy Shorts", price: 12, image: "assets/products/shorts.png"),
  Product(id: '2', title: "Karate Kid", price: 20, image: "assets/products/karati.png"),
  Product(id: '3', title: "Denim Jeans", price: 30, image: "assets/products/jeans.png"),
  Product(id: '4', title: "Red Backpack", price: 45, image: "assets/products/backpack.png"),
];

// final productsProvider = Provider((ref) {
//   return allProducts;
// });

// final reducedProductsProvider = Provider((ref) {
//   return allProducts.where((p) => p.price < 30).toList();
// });

/// generated providers; run command- dart run build_runner watch
@riverpod
List<Product> products(ref) {
  return allProducts;
}

@riverpod
List<Product> reducedProducts(ref) {
  return allProducts.where((p) => p.price < 30).toList();
}