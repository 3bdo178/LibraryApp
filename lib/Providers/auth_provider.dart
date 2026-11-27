import 'package:flutter/foundation.dart';
import 'package:practice1/Models/auth_model.dart';
import 'package:practice1/Services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? signUp;
  AuthModel? login;
  Future signUpProvider({
    required String email,
    required String password,
    required String name,
    String? phone,
  }) async {
    signUp = await AuthService.signUp(
      email: email,
      password: password,
      name: name,
    );
  }

  Future loginProvider({
    required String email,
    required String password,
  }) async {
    login = await AuthService.login(email: email, password: password);
  }
}
