import 'package:flutter/foundation.dart';

class AuthModel 
{
  AuthModel({required this.status, required this.message});
  bool status;
  String message;
  factory AuthModel.fromJson(Map<String,dynamic> json)
  {
    return AuthModel(status: json["statusCode"], message: json["message"]);
  }
}