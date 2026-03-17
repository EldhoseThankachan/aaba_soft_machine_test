import 'package:flutter/cupertino.dart';

import '../models/product_model.dart';
import '../services/dependancy_injection.dart';

class ProductController with ChangeNotifier {
  List<ProductModel>? pList = [];

  bool isLoading = false;

  String? errorMessage;

  void toggle() {
    isLoading = !isLoading;
    notifyListeners();
  }

  Future<void> fetch() async {
    toggle();
    errorMessage = null;

    try {
      pList = await apiServices.fetchProducts();

      if (pList == null || pList!.isEmpty) {
        errorMessage = "No Products Found";
      }
    } catch (e) {
      errorMessage = "Failed to load products";
    }

    toggle();
  }
}
