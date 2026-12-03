import 'package:e_commerce_app/providers/product_provider.dart';
import 'package:e_commerce_app/screens/cartpage.dart';
import 'package:e_commerce_app/widgets/productCard_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final providerObject = context.read<ProductProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text("Shopping"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        actions: [
          IconButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Cartpage()),
            ),
            icon: Icon(Icons.shopping_cart),
          ),
        ],
      ),

      body: SizedBox(
        width: double.infinity,
        child: Expanded(
          child: Consumer<ProductProvider>(
            builder: (context, value, child) {
              final data = value.productList?.products;
              if (data == null) {
                providerObject.getProducts();
                return Center(child: CircularProgressIndicator());
              } else {
                return GridView.builder(
                  itemCount: data.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 1.2,
                    mainAxisSpacing: 10,
                  ),
                  itemBuilder: (context, index) {
                    return ProductcardItem(productModel: data[index]);
                  },
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
