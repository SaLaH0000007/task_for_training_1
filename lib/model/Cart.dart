import 'package:flutter/material.dart';
import 'package:task_for_training_1/product_model.dart';

class Cart with ChangeNotifier {
  // static final Cart _instance = Cart._internal();
  //
  // factory Cart() => _instance;
  //
  // Cart._internal();
  //
  // static Cart get instance => _instance;
  List<Product> _items = [];

  double get totalAmount {
    var total = 0.0;
    for (var item in _items) {
      total += item.price;
    }
    return total;
  }

  List<Product> get items => _items;

  int get itemCount {
    return _items.length;
  }

  void addItem(Product product) {
    _items.add(product);
    notifyListeners();
  }

  void removeItem(int index) {
    _items.removeAt(index);
    notifyListeners();
  }
}
