import '../../core/services/supabase_service.dart';
import '../models/user_model.dart';
import '../repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final SupabaseService _supabase;

  UserRepositoryImpl(this._supabase);

  @override
  Future<UserModel> getById(String id) async {
    final data = await _supabase.fetchById(
      'utilisateurs',
      'id',
      id,
    );

    return UserModel.fromJson(data);
  }

  @override
  Future<void> create(UserModel user) async {
    await _supabase.insert(
      'utilisateurs',
      user.toJson(),
    );
  }

  @override
  Future<void> update(UserModel user) async {
    await _supabase.update(
      'utilisateurs',
      user.toJson(),
      'id',
      user.id,
    );
  }

  @override
  Future<bool> delete(String id) async {
    return await _supabase.delete(
      'utilisateurs',
      'id',
      id,
    );
  }
}