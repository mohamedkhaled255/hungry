import 'package:dio/dio.dart';
import 'package:hungry/Core/network/api_exceptions.dart';
import 'package:hungry/Core/network/dio_client.dart';

class ApiServices {
  final DioClient _dioClient = DioClient();


  //get
  Future<dynamic> get(String endPoint) async {
    try {

      final response = await _dioClient.dio.get(endPoint);
      return response.data;
    } on DioError catch (e) {
      return ApiExceptions.handleError(e);
    }
  }

  //post
  Future<dynamic> post(String endPoint,dynamic body) async {
    try {
      final response = await _dioClient.dio.post(endPoint,data: body);
      print("Final URL : ${response.realUri}");
      print("Status code : ${response.statusCode}");
      print("Response data : ${response.data}");
      return response.data;
    } on DioError catch (e) {
      return ApiExceptions.handleError(e);
    }
  }

  //put

  Future<dynamic> put(String endPoint,Map<String,dynamic> body) async {
    try {
      final response = await _dioClient.dio.put(endPoint,data: body);
      return response.data;
    } on DioError catch (e) {
      return ApiExceptions.handleError(e);
    }
  }

//delete
  Future<dynamic> delete(String endPoint,Map<String,dynamic> body) async {
    try {
      final response = await _dioClient.dio.delete(endPoint,data: body);
      return response.data;
    } on DioError catch (e) {
      return ApiExceptions.handleError(e);
    }
  }

}
