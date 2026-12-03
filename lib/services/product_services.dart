import 'package:dio/dio.dart';
import 'package:e_commerce_app/models/product_model.dart';

// class ProductServices {
//   static Dio dio = Dio();

//   static Future<ProductList> getProducts() async {
//     try {
//       final Response response = await dio.get(
//         "https://e-shoppingapi.runasp.net/api/products",
//       );
//       // print(response.data);
//       return ProductList.fromJson(response.data);
//     } on DioException catch (DioExceptionError) {
//       throw Exception(DioExceptionError.toString());
//     } catch (AnothrException) {
//       throw Exception(AnothrException.toString());
//     }
//   }
// }

class ProductServices {
  static Dio dio = Dio();

  static Future<ProductList> getProducts() async {
    try {
      final Response response = await dio.get(
        "https://e-shoppingapi.runasp.net/api/products",
      );

      return ProductList.fromJson(response.data);
    } on DioException catch (DioExceptionError) {
      throw Exception(DioExceptionError.toString());
    } catch (AnotherError) {
      throw Exception(AnotherError.toString());
    }
  }
}
