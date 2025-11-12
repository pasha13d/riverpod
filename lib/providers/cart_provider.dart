import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frpod/models/product.dart';

class CartNotifier extends Notifier<Set<Product>> {
  // initial value
  @override
  Set<Product> build() {
    return const {
      Product(id: '4', title: "Red Backpack", price: 45, image: "assets/products/backpack.png"),
    };
  }

  // methods to update state
  void addProduct(Product product){
    if(!state.contains(product)){
      state = {...state, product};
    }
  }

  void removeProduct(Product product){
    if(state.contains(product)){
      state = state.where((p) => p.id != product.id).toSet();
    }
  }

  // final totalProvider((ref) {
  //   final cartProducts = ref.watch(cartNotifierProvider);
  //   int total = 0;
  //
  //   for(Product product in cartProducts){
  //     total += product.price;
  //   }
  //
  //   return total;
  // });

// final reducedProductsProvider = Provider((ref) {
//   return allProducts.where((p) => p.price < 30).toList();
// });

}

final cartNotifierProvider = NotifierProvider<CartNotifier, Set<Product>>(() {
  return CartNotifier();
});

final totalProvider = Provider((ref) {
  final cartProducts = ref.watch(cartNotifierProvider);
  int total = 0;

  for(Product product in cartProducts){
    total += product.price;
  }

  return total;
});
/// generated code
// @riverpod
// int cartTotal(ref) {
//   final cartProducts = ref.watch(cartNotifierProvider);
//   int total = 0;
//
//   for(Product product in cartProducts){
//     total += product.price;
//   }
//
//   return total;
// }