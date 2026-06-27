import '../../features/auth/data/models/user_model.dart';

abstract class UserRepository {
  Future<UserModel> getById(String id);

  Future<void> create(UserModel user);

  Future<void> update(UserModel user);

  Future<bool> delete(String id);
}
