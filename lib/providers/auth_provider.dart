import 'package:ecommerce_project/models/auth_model.dart';
import 'package:ecommerce_project/services/auth_service.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? authModel;

  Future<bool> signup({
    required String name,
    required String phone,
    required String password,
    required String email,
  }) async {
    final response = await AuthService.signup(
      name: name,
      phone: phone,
      password: password,
      email: email,
    );
    authModel = response;
    return response.status;
    
  }
  Future<bool> login({
   
    required String password,
    required String email,
  }) async {
    final response = await AuthService.login(
     
      password: password,
      email: email,
    );
    authModel = response;
    return response.status;

  }
}
