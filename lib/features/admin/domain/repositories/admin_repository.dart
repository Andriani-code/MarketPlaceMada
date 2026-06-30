abstract class AdminRepository {
  Future<List<Map<String, dynamic>>> getAllUsers();
  Future<void> suspendUser(String userId, bool suspend);
  Future<Map<String, dynamic>> getStats();
  Future<List<Map<String, dynamic>>> getAllCategories();
  Future<Map<String, dynamic>> createCategory(Map<String, dynamic> data);
  Future<void> updateCategory(int id, Map<String, dynamic> data);
  Future<void> deleteCategory(int id);
  Future<List<Map<String, dynamic>>> getAllProducts({String? statut});
  Future<void> updateProductStatut(int id, String statut);
  Future<void> deleteProduct(int id);
  Future<List<Map<String, dynamic>>> getAllReviews();
  Future<void> deleteReview(int id);
}