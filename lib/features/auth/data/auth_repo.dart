import 'package:dio/dio.dart';
import 'package:hungry/Core/network/api_error.dart';
import 'package:hungry/Core/network/api_exceptions.dart';
import 'package:hungry/Core/network/api_services.dart';
import 'package:hungry/Core/utils/pref_helper.dart';
import 'package:hungry/features/auth/data/user_model.dart';

class AuthRepo {
  ApiServices apiServices = ApiServices();
  bool isGuest = false;
  UserModel? _currentUser;

  //login
  Future<UserModel?> login(String email, String password) async {
    try {
      final response = await apiServices.post("/login", {
        "email": email,
        "password": password,
      });
      if (response is ApiError) {
        throw response;
      }
      if (response is Map<String, dynamic>) {
        final msg = response['message'];
        final code = response['code'];
        final data = response['data'];
        if (code != 200 && code != 201) {
          throw ApiError(message: msg);
        }
        final user = UserModel.fromJson(data);
        if (user.token != null) {
          await PrefHelper.saveToken(user.token!);
        }
        isGuest = false;
        _currentUser = user;

        return user;
      } else {
        throw ApiError(message: "UnExcepted error from server");
      }
    } on DioError catch (e) {
      throw ApiExceptions.handleError(e);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }

  //Signup
  Future<UserModel?> signUp(String name, String email, String password) async {
    try {
      final response = await apiServices.post("/register", {
        "name": name,
        "email": email,
        "password": password,
      });

      print("Response type :${response.runtimeType}");
      print("Response value :$response");
      if (response is ApiError) {
        if (response.statusCode == 302) {
          throw ApiError(message: "This email Already taken");
        }
        throw response;
      }
      if (response is String) {
        throw ApiError(message: "this  email was taken ya alby");
      }

      if (response is Map<String, dynamic>) {
        final msg = response['message'];
        final code = response['code'];
        final coder = int.parse(code);
        final data = response['data'];
        if (coder != 200 && coder != 201) {
          throw ApiError(message: msg ?? "UnKnown error");
        }
        final user = UserModel.fromJson(data);
        if (user.token != null) {
          await PrefHelper.saveToken(user.token!);
        }
        isGuest = false;
        _currentUser = user;
        return user;
      } else {
        throw ApiError(message: "UnExcepted error from server");
      }
    } on DioError catch (e) {
      throw ApiExceptions.handleError(e);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }

  //Get profile data
  Future<UserModel?> getProfileData() async {
    try {
      final token = await PrefHelper.getToken();
      if (token == null || token == "guest") {
        return null;
      }
      final response = await apiServices.get("/profile");
      final user = UserModel.fromJson(response['data']);
      _currentUser = user;
      return user;
    } on DioError catch (e) {
      throw ApiExceptions.handleError(e);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }


  //update profile

  Future<UserModel> updateProfile(
      {required String name, required String email, required String address, String? visa, String? imagePath,}) async {
    try {
      final formData = FormData.fromMap({
        "name": name,
        "email": email,
        "address": address,
        if (visa != null && visa.isNotEmpty) "Visa": visa,
        if (imagePath != null && imagePath.isNotEmpty)
          "image": await MultipartFile.fromFile(
            imagePath,
            filename: "profile.jpg",
          ),
      });
      final response = await apiServices.post("/update-profile", formData);

     
      

      if (response is Map<String, dynamic>) {
        final msg = response['message'];
        final code = response['code'];
        final coder = int.parse(code);
        final data = response['data'];
        if (coder != 200 && coder != 201) {
          throw ApiError(message: msg ?? "UnKnown error");
        }
        final user = UserModel.fromJson(data);

        _currentUser = user;

        return user;
      } else {
        throw ApiError(message: "UnExcepted error from server");
      }
    } on DioError catch (e) {
      throw ApiExceptions.handleError(e);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }

  //logout

  Future<void> logout() async {
    final response = await apiServices.post("/logout", {});

    if (response['data'] != null) {
      throw ApiError(message: 'error');
    }
    await PrefHelper.clearToken();
    isGuest = true;
    _currentUser = null;
  }

// autologin
  Future<UserModel?> autoLogin() async {
    final token = await PrefHelper.getToken();
   

    if (token == null || token == 'guest') {
      
      isGuest = true;
      _currentUser = null;
      return null;
    }

    
    isGuest = false;

    try {
      final user = await getProfileData();
     
      _currentUser = user;
      return user;
    } catch (e) {
    
      
      await PrefHelper.clearToken();
      isGuest = true;
      _currentUser = null;
      return null;
    }
  }


Future<void> continueAsGuest() async{
    isGuest = true;
    _currentUser = null;

    await PrefHelper.saveToken("guest");
}

  UserModel? get currentUser => _currentUser;

  bool  get isLoggedIn => !isGuest && _currentUser != null;
}



