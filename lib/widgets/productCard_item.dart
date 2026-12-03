import 'package:e_commerce_app/models/product_model.dart';
import 'package:flutter/material.dart';

// class ProductcardItem extends StatelessWidget {
//   final ProductModel product;

//   ProductcardItem({super.key, required this.product});

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 20,
//       child: Column(
//         mainAxisAlignment: .center,
//         children: [
//           ClipRect(child: Image.network(product.image, width: 210, height: 30)),
//           SizedBox(),

//           Text(product.name, maxLines: 1),
//           SizedBox(),
//           Text(product.description, maxLines: 2),

//           Row(
//             mainAxisAlignment: .center,
//             children: [
//               Text(
//                 product.price.toString(),
//                 style: TextStyle(color: Colors.blue),
//               ),

//               FilledButton.icon(
//                 onPressed: () {},
//                 icon: Icon(Icons.add_shopping_cart),
//                 label: Text("Add"),
//                 style: FilledButton.styleFrom(
//                   padding: const EdgeInsets.symmetric(horizontal: 6),
//                   minimumSize: const Size(0, 30),
//                   tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:provider/provider.dart';

class ProductcardItem extends StatelessWidget {
  final ProductModel productModel;
  ProductcardItem({required this.productModel, super.key});

  @override
  Widget build(BuildContext context) {
    // final ProviderObjct = context.read<CartProvider>();
    return Card(
      margin: const EdgeInsets.all(4),
      elevation: 20,
      borderOnForeground: true,
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Column(
          mainAxisAlignment: .spaceBetween,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  productModel.image,
                  width: 210,
                  height: 30,
                ),
              ),
            ),
            SizedBox(height: 2),
            Text(
              productModel.name,
              maxLines: 1,
              style: TextStyle(
                fontSize: 10,
                fontWeight: .bold,
                color: Colors.black,
              ),
            ),

            SizedBox(height: 2),
            Text(
              productModel.description,
              maxLines: 2,
              style: TextStyle(
                fontSize: 5,
                fontWeight: .bold,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: 2),

            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(
                  "\$${productModel.price}",
                  style: const TextStyle(
                    color: Color(0xFF123B63),
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                  ),
                ),

                SizedBox(width: 4),

                FilledButton.icon(
                  onPressed: () async {
                    // await ProviderObjct.addcarts(
                    //   id: productModel.id,
                    //   quantity: 1,
                    // );

                    // ScaffoldMessenger.of(context).showSnackBar(
                    //   const SnackBar(content: Text("Added Successfully")),
                    // );
                  },
                  icon: const Icon(Icons.add_shopping_cart, size: 14),
                  label: Text("Add", style: TextStyle(fontSize: 11)),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    minimumSize: const Size(0, 30),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
