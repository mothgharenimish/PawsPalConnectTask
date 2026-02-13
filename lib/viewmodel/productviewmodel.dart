
import 'package:flutter/cupertino.dart';
import 'package:flutterappstore/model/productmodel.dart';
import 'package:flutterappstore/repository/productrepository.dart';

class ProductViewModel extends ChangeNotifier {

  final repo = ProductRepository();
  List<ProductData> products = [];
  bool isLoading = false;
  String? error;

  Future<void> getProduct() async {
    try {

      isLoading = true;
      notifyListeners();

      products = await repo.fetchProducts();

      error = null;

    } catch(e) {
      error = e.toString();

    }

    isLoading = false;
    notifyListeners();
  }
}