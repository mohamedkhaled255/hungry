import 'package:dio/dio.dart';
import 'package:hungry/Core/network/api_services.dart';
import 'package:hungry/features/cart/data/cart_model.dart';

import '../../../Core/network/api_error.dart';
import '../../../Core/network/api_exceptions.dart';

class CartRepo{
final  ApiServices _apiServices = ApiServices();
  //add to cart

  Future<void> addToCart(CartRequestModel cartData)async{
    try {
      final res = await _apiServices.post("/cart/add", cartData.toJson());
      print("ELCARRRRT TAMAAAAM");
    } on DioError catch (e) {
      throw ApiExceptions.handleError(e);
    }catch (e){
      throw ApiError(message: e.toString());
    }
  }



Future<GetCartResponse?> getCartData() async {
  try {
    final res = await _apiServices.get("/cart");

    return GetCartResponse.fromJson(res);
  } on DioException catch (e) {
    final statusCode = e.response?.statusCode;
    final data = e.response?.data;

    print("CART ERROR CODE: $statusCode");
    print("CART ERROR DATA: $data");

    // 👇 workaround مهم
    if (statusCode == 500) {
      return GetCartResponse.fromJson({
        "data": []
      });
    }

    throw ApiExceptions.handleError(e);
  } catch (e) {
    throw ApiError(message: e.toString());
  }
}

  Future<void> removeCartItem(int id)async{
    try {
      final res = await _apiServices.delete("/cart/remove/$id", {});
      if(res["code"] == 200 && res["data"]==null){
        throw ApiError(message: res["message"]);
      }
    } catch (e) {
     throw ApiError(message: "Remove from cart :${e.toString()}");
    }
  }
}