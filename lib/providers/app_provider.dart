import 'package:flutter/foundation.dart';
import '../models/fabric_model.dart';

class AppProvider extends ChangeNotifier {
  bool _isDarkMode = false;
  String _selectedLanguage = 'English';
  String? _userName;
  String? _userEmail;
  String? _userPhone;
  bool _isLoggedIn = false;
  int _currentNavIndex = 0;

  bool get isDarkMode => _isDarkMode;
  String get selectedLanguage => _selectedLanguage;
  String? get userName => _userName;
  String? get userEmail => _userEmail;
  String? get userPhone => _userPhone;
  bool get isLoggedIn => _isLoggedIn;
  int get currentNavIndex => _currentNavIndex;

  void toggleDarkMode() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  void setLanguage(String language) {
    _selectedLanguage = language;
    notifyListeners();
  }

  void setNavIndex(int index) {
    _currentNavIndex = index;
    notifyListeners();
  }

  void login({required String name, required String email, String? phone}) {
    _userName = name;
    _userEmail = email;
    _userPhone = phone;
    _isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    _userName = null;
    _userEmail = null;
    _userPhone = null;
    _isLoggedIn = false;
    notifyListeners();
  }

  void updateProfile({String? name, String? phone}) {
    if (name != null) _userName = name;
    if (phone != null) _userPhone = phone;
    notifyListeners();
  }
}
