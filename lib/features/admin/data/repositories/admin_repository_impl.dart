import 'package:marketplacemada/features/admin/data/datasources/admin_remote_datasource.dart';
import 'package:marketplacemada/features/admin/domain/repositories/admin_repository.dart';

class AdminRepositoryImpl implements AdminRepository {
  final AdminRemoteDataSource remoteDataSource;

  AdminRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Map<String, dynamic>>> getAllUsers() => remoteDataSource.getAllUsers();

  @override
  Future<void> suspendUser(String userId, bool suspend) => remoteDataSource.suspendUser(userId, suspend);

  @override
  Future<Map<String, dynamic>> getStats() => remoteDataSource.getStats();

  @override
  Future<List<Map<String, dynamic>>> getAllCategories() => remoteDataSource.getAllCategories();

  @override
  Future<Map<String, dynamic>> createCategory(Map<String, dynamic> data) => remoteDataSource.createCategory(data);

  @override
  Future<void> updateCategory(int id, Map<String, dynamic> data) => remoteDataSource.updateCategory(id, data);

  @override
  Future<void> deleteCategory(int id) => remoteDataSource.deleteCategory(id);

  @override
  Future<List<Map<String, dynamic>>> getAllProducts({String? statut}) => remoteDataSource.getAllProducts(statut: statut);

  @override
  Future<void> updateProductStatut(int id, String statut) => remoteDataSource.updateProductStatut(id, statut);

  @override
  Future<void> deleteProduct(int id) => remoteDataSource.deleteProduct(id);

  @override
  Future<List<Map<String, dynamic>>> getAllReviews() => remoteDataSource.getAllReviews();

  @override
  Future<void> deleteReview(int id) => remoteDataSource.deleteReview(id);
}