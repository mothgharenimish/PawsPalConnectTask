import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodel/productviewmodel.dart';
import '../widgets/productcard.dart';

class Productlistpage extends StatefulWidget {
  const Productlistpage({super.key});

  @override
  State<Productlistpage> createState() => _ProductlistpageState();
}

class _ProductlistpageState extends State<Productlistpage> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProductViewModel>(context, listen: false).getProduct();
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<ProductViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Store App"),
        centerTitle: true,
      ),
      body: vm.isLoading
          ? const Center(child: CircularProgressIndicator())
          : vm.error != null
          ? Center(child: Text(vm.error!))
          : RefreshIndicator(
        onRefresh: vm.getProduct,
        child: ListView.builder(
          itemCount: vm.products.length,
          itemBuilder: (context, index) {
            return Productcard(vm.products[index]);
          },
        ),
      ),
    );
  }
}

