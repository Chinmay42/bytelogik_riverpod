import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:crypto/crypto.dart';

class UserService {
  static const String _usersKey = "users";
  static const String _loggedInUserKey = "loggedInUser";

  String _hashPassword(String password) {
    final bytes = utf8.encode(password);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  Future<Map<String, String>> _getUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_usersKey);
    if (data == null) return {};
    return Map<String, String>.from(jsonDecode(data));
  }

  Future<bool> signUp(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final users = await _getUsers();
    if (users.containsKey(email)) return false;

    users[email] = _hashPassword(password);
    await prefs.setString(_usersKey, jsonEncode(users));
    return true;
  }

  Future<bool> login(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final users = await _getUsers();
    final hashedInput = _hashPassword(password);

    if (users[email] == hashedInput) {
      await prefs.setString(_loggedInUserKey, email);
      return true;
    }
    return false;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_loggedInUserKey);
  }

  Future<String?> getLoggedInUser() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_loggedInUserKey);
  }
}
