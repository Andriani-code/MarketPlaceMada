import 'package:marketplacemada/features/admin/domain/repositories/vendeur_admin_repository.dart';

class GetVendeursEnAttenteUseCase {
  final VendeurAdminRepository repository;

  GetVendeursEnAttenteUseCase(this.repository);

  Future<List<Map<String, dynamic>>> call() {
    return repository.getVendeursEnAttente();
  }
}
