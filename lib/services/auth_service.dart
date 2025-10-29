import '../models/user_model.dart';
import 'storage_service.dart';

class AuthService {
  final StorageService _storage = StorageService();

  Future<void> signup(String name, String email) async {
    final user = UserModel(name: name, email: email);
    await _storage.saveUser(user);
  }

  Future<UserModel?> login(String email) async {
    final u = await _storage.loadUser();
    if (u == null) return null;
    if (u.email == email) return u;
    return null;
  }

  Future<void> logout() async {
    await _storage.clearUser();
  }
}
