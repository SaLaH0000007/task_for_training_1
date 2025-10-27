import 'package:task_for_training_1/product_model.dart';

import 'package:flutter/material.dart';

class favorite with ChangeNotifier {
  List<Product> _items = [];

  List<Product> get items => _items;

  void add(Product item) {
    _items.add(item);
    notifyListeners();
  }

  bool isEmpty() {
    return _items.isEmpty;
  }

  void remove(Product item) {
    _items.remove(item);
    notifyListeners();
  }
}
