import 'package:dio/dio.dart';
import 'package:hungry/Core/network/api_error.dart';

class ApiExceptions {
  static ApiError handleError(DioError error) {

    final statusCode = error.response?.statusCode;
    final data = error.response?.data;
    if(statusCode!=null){
      return ApiError(message:data["message"] ,statusCode: statusCode);
    }
    // if(statusCode ==302){
    //   throw ApiError(message: "This email Already taken");
    // }
    print(statusCode);
    print(data);
    switch (error.type) {
      case DioErrorType.connectionTimeout:
        return ApiError(
          message: 'Connection timeout ,please check your internet connection',
        );

      case DioErrorType.sendTimeout:
        return ApiError(message: 'Request timeout please try again');

      case DioErrorType.receiveTimeout:
        return ApiError(message: 'Response timeout please try again');
      case DioErrorType.badResponse:
        return ApiError(message: error.toString());

      default:
        return ApiError(message: "something went wrong");
    }
  }
}
