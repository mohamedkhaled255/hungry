import 'package:dio/dio.dart';
import 'package:hungry/Core/network/api_error.dart';
import 'package:hungry/Core/network/api_services.dart';
import 'package:hungry/features/home/data/models/product_model.dart';
import 'package:hungry/features/home/data/models/topping_model.dart';

import '../../../../Core/network/api_exceptions.dart';

class ProductRepo {
  final ApiServices _apiServices = ApiServices();

  // get products
  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await _apiServices.get("/products/");
      return (response["data"] as List)
          .map((product) => ProductModel.fromJson(product))
          .toList();
    } catch (e) {
      print(e.toString());
      return [];
    }
  }

  // get toppings
  Future<List<ToppingModel>> getToppings() async {
    try {
      final response = await _apiServices.get("/toppings");
      return (response["data"] as List)
          .map((topping) => ToppingModel.fromJson(topping))
          .toList();
    } on Exception catch (e) {
     print(e.toString());
     return [];
    }
  }

  // get toppings
  Future<List<ToppingModel>> getOptions() async {
    try {
      final response = await _apiServices.get("/side-options");
      return (response["data"] as List)
          .map((option) => ToppingModel.fromJson(option))
          .toList();
    } on Exception catch (e) {
      print(e.toString());
      return [];
    }
  }
}
