import 'package:dio/dio.dart';
import 'package:practice1/Models/auth_model.dart';

class AuthService 
{
  static Dio dio = Dio();
  static Future<AuthModel> signUp({required String email, required String password, required String name, String? phone })
 async {
   try
   {
    Response response = await dio.post("https://librarysystemflutterteam.runasp.net/api/Registration/SignUp",data:
    {
    "Email": email,
    "password": password,
    "Name": name,
    "phone": phone
    }
    );
    return AuthModel.fromJson(response.data);
   } on DioException catch(exception)
   {
    throw Exception(exception);
   } catch(exception)
   {
    throw Exception(exception);
   }
  }
  static Future<AuthModel> login({required String email, required String password})
 async {
   try
   {
    Response response = await dio.post("https://librarysystemflutterteam.runasp.net/api/Registration/SignIn",data:
    {
    "Email": email,
    "password": password,
    }
    );
    return AuthModel.fromJson(response.data);
   } on DioException catch(exception)
   {
    throw Exception(exception);
   } catch(exception)
   {
    throw Exception(exception);
   }
  }
}