import 'package:login_page/data/model/api_response.dart';

import 'auth_api.dart';
import 'model/login_data.dart';

class AuthRepository {
  AuthApi authApi;
  AuthRepository(this.authApi);

  Future<ApiResponse<LoginData>> login(String email, String password) async {
    return await authApi.login(email: email, password: password);
  }
}
