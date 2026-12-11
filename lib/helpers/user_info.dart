import 'package:shared_preferences/shared_preferences.dart';

class UserInfo {
  static const String _tokenKey = 'token';
  static const String _usernameKey = 'username';

  Future<void> setLogin(String username) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString(_tokenKey, 'login');
    await pref.setString(_usernameKey, username);
  }

  Future<bool> isLogin() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString(_tokenKey) != null;
  }

  Future<String> getUsername() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString(_usernameKey) ?? 'Admin';
  }

  Future<void> logout() async {
    final pref = await SharedPreferences.getInstance();
    await pref.remove(_tokenKey);
    await pref.remove(_usernameKey);
  }
}
