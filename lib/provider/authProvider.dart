import 'package:flutter/material.dart';
import '../model/deliveryBoyModel.dart';
import '../service/deliveryData.dart';
import '../service/sharedPrefrence.dart';

class AuthProvider with ChangeNotifier {
  bool _isLoading = false;
  String? _errorMessage;
  DeliveryBoyModel? _authUser;
  bool _isLogged = false;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  DeliveryBoyModel? get authUser => _authUser;
  bool get isLogged => _isLogged;
  final sharedPref = SharedPref();
  Future<void> deliveryBoyLogin(String phone, String otp) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      for (final item in mockDeliveryBoyList) {
        final doc = DeliveryBoyModel.fromJson(item);
        print(doc);
        if (doc.phone == phone) {
          if (doc.otp == otp) {
            await sharedPref.saveToken(doc.token, doc.name);

            _authUser = doc;
            _isLogged = true;
            _isLoading = false;
            notifyListeners();
            return;
          } else {
            _errorMessage = "Invalid OTP";
            _isLoading = false;
            notifyListeners();
            return;
          }
        }
      }

      _errorMessage = "Invalid phone number";
      _isLoading = false;
      notifyListeners();
    } catch (e, stack) {
      debugPrint("Login error: $e");
      debugPrintStack(stackTrace: stack);

      _errorMessage = "Something went wrong";
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void logout() {
    _authUser = null;
    _isLogged = false;
    notifyListeners();
  }

  Future<void> checkLogin() async {
    final token = await sharedPref.getToken();
    _isLogged = token != null;
    notifyListeners();
  }

  getProfile() async {
    final token = await sharedPref.getToken();

    final deliveryBoyJson = mockDeliveryBoyList.firstWhere(
      (e) => e['token'] == token,
    );

    final deliveryBoy = DeliveryBoyModel.fromJson(deliveryBoyJson);
    _authUser = deliveryBoy;
    print(_authUser);
    notifyListeners();
  }

  updateProfile(DeliveryBoyModel user) {}
}
