import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../storage/token_storage.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _service = AuthService();

  bool loading = false;

  Future<bool> login(
      String email,
      String password) async {
    try {
      loading = true;
      notifyListeners();

      final result = await _service.login(
        email: email,
        password: password,
      );

      await TokenStorage.saveToken(
          result.token);

      loading = false;
      notifyListeners();

      return true;
    } catch (e) {
      loading = false;
      notifyListeners();

      return false;
    }
  }
}