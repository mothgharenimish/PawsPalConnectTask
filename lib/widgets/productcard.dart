import 'package:flutter/material.dart';
import 'package:flutterappstore/model/productmodel.dart';
import 'package:flutterappstore/views/ProductDetails.dart';
import 'package:provider/provider.dart';

import '../viewmodel/cartviewmodel.dart';

class Productcard extends StatelessWidget {

  final ProductData product;

  Productcard(this.product);
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(8),
      child: ListTile(
        leading: Image.network(product.image, height: 60,width: 60,),
        title: Text(product.title, maxLines: 1),
        subtitle: Text("₹ ${product.price}"),
        trailing: IconButton(
          icon: Icon(Icons.add_shopping_cart),
          onPressed: () {
            Provider.of<CartViewModel>(context, listen: false)
                .addToCart(product);
          },
        ),
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => ProductDetails(product)));
        },
      ),
    );
  }
}
