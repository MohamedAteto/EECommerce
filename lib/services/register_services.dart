import 'package:dio/dio.dart';
import 'package:e_commerce_app/models/register_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegisterServices {
  static Dio dio = Dio();

  static Future<RegisterModel> SignUp({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      final Response response = await dio.post(
        "https://e-shoppingapi.runasp.net/api/auth/register",
        data: {
          "name": name,
          "email": email,
          "phone": phone,
          "password": password,
        },
      );

      return RegisterModel.fromJson(response.data);
    } on DioException catch (DioExceptionError) {
      throw Exception(DioExceptionError.toString());
    } catch (AnothrException) {
      throw Exception(AnothrException.toString());
    }
  }

  static Future<RegisterModel> Login({
    required String email,
    required String password,
  }) async {
    try {
      final Response response = await dio.post(
        "https://e-shoppingapi.runasp.net/api/auth/login",
        data: {"email": email, "password": password},
      );

      RegisterModel model = RegisterModel.fromJson(response.data);

      if (model.status) {
        SharedPreferences pref = await SharedPreferences.getInstance();
        await pref.setString("token", model.data!["token"]);
      }

      return model;
    } on DioException catch (DioExceptionError) {
      throw Exception(DioExceptionError.toString());
    } catch (AnothrException) {
      throw Exception(AnothrException.toString());
    }
  }
}
