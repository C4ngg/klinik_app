import '../helpers/user_info.dart';

class LoginService {
  // Login dummy sesuai contoh pada modul: admin / admin.
  Future<bool> login(String username, String password) async {
    if (username == 'admin' && password == 'admin') {
      await UserInfo().setLogin(username);
      return true;
    }
    return false;
  }
}
