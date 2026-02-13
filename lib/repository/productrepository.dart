
import 'dart:convert';

import 'package:flutterappstore/model/productmodel.dart';
import 'package:http/http.dart' as http;


class ProductRepository {

  final url = Uri.parse("https://fakestoreapi.com/products");
  Future<List<ProductData>> fetchProducts() async {

    final response = await http.get(url);

    print(response);

    if (response.statusCode == 200) {
      List data = json.decode(response.body);
      print(data);
      return data.map((e) => ProductData.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load products");
    }

  }
}