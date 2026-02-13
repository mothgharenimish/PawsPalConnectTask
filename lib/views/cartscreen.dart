import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodel/cartviewmodel.dart';

class CartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: Text("My Cart")),
      body: cart.items.isEmpty
          ? Center(child: Text("Cart is empty"))
          : Column(
        children: [
          Expanded(
            child: ListView(
              children: cart.items.entries.map((e) {
                final product = cart.products[e.key]!;
                return ListTile(
                  leading: Image.network(product.image, height: 50,width: 50,),
                  title: Text(product.title, maxLines: 1),
                  subtitle:
                  Text("₹ ${product.price} × ${e.value}"),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                          onPressed: () =>
                              cart.decrease(e.key),
                          icon: Icon(Icons.remove)),
                      IconButton(
                          onPressed: () =>
                              cart.increase(e.key),
                          icon: Icon(Icons.add)),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16),
            child: Text("Total: ₹ ${cart.total}",
                style: TextStyle(fontSize: 22)),
          )
        ],
      ),
    );
  }
}
