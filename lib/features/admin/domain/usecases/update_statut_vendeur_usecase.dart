import 'package:marketplacemada/features/admin/domain/repositories/vendeur_admin_repository.dart';

class UpdateStatutVendeurUseCase {
  final VendeurAdminRepository repository;

  UpdateStatutVendeurUseCase(this.repository);

  Future<void> call(String idVendeur, String nouveauStatut) {
    return repository.updateStatutVendeur(idVendeur, nouveauStatut);
  }
}
