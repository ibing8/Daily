import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/response/users.dart';

class AuthService {
  static String? token;
  static String? usernames;
  static Users? users;

  Future<bool> login({
    required String username,
    required String password,
  }) async {
    try {
      var data = FormData.fromMap({
        'username': username,
        'password': password
      });
      var response = await Dio().post(
        "${AppConfig.baseUrl}/api/login",
        options: Options(
        headers: {
          "Content-Type": "application/json",
        },
        ),
          data: data,
      );
      
      if (response.statusCode != 200)
        return false;

      Map obj = response.data;
      token = obj["access_token"];
      usernames = username;
      users = await UsersService().getUser(username);
      
      return true;
    } on Exception catch (_) {
      print(_);
      return false;
    }
    
  }
}