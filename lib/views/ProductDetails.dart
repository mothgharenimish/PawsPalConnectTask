import 'package:flutter/material.dart';
import 'package:flutterappstore/model/productmodel.dart';
import 'package:provider/provider.dart';

import '../viewmodel/cartviewmodel.dart';

class ProductDetails extends StatelessWidget {
  final ProductData product;

  ProductDetails(this.product);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);   // 🔙 Back
          },
        ),
        title: const Text("Product Details"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: 250,
                width: double.infinity,
                child: Image.network(
                  product.image,
                  fit: BoxFit.contain,
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          product.category,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Row(
                          children: [
                            buildStarRating(product.rating.rate),
                            const SizedBox(width: 5),
                            Text("(${product.rating.rate})"),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    Text(
                      product.description + "In marketing and economics, a product is any object, service, or "
                          "system offered to a market to satisfy a customer’s need or want. "
                          "Products may be tangible, such as physical goods that can be touched and owned, or intangible, "
                          "such as services, digital offerings, or rights that provide value without physical form."
                          " Products are created through processes of design, production, and distribution, and they play a "
                          "central role in commercial exchange, consumer behavior, and organizational strategy.In marketing and economics, a product is any object, service, or system offered to a market to satisfy a customer’s "
                          "need or want.[1] Products may be tangible, such as "
                          "physical goods that can be touched and owned, or intangible, such as "
                          "services, digital offerings, or rights that provide value without physical form. "
                          "Products are created through processes of design, production, and distribution, and they play a "
                          "central role in commercial exchange, consumer behavior, and organizational strategy.",
                      style: const TextStyle(fontSize: 14),
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text("Added to Cart"),
                              content: const Text(
                                "Product successfully added to your cart.",
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Provider.of<CartViewModel>(context, listen: false)
                                        .addToCart(product);
                                    Navigator.pop(context);
                                  },
                                  child: const Text("OK"),
                                ),
                              ],
                            ),
                          );
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "₹ ${product.price}",
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const Icon(
                              Icons.add_shopping_cart,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildStarRating(double rating) {
    int fullStars = rating.floor();
    bool hasHalfStar = (rating - fullStars) >= 0.5;

    return Row(
      children: List.generate(5, (index) {
        if (index < fullStars) {
          return const Icon(Icons.star, color: Colors.amber, size: 20);
        } else if (index == fullStars && hasHalfStar) {
          return const Icon(Icons.star_half, color: Colors.amber, size: 20);
        } else {
          return const Icon(Icons.star_border, color: Colors.grey, size: 20);
        }
      }),
    );
  }
}
