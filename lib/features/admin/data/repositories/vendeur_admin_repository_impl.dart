import 'package:marketplacemada/features/admin/domain/repositories/vendeur_admin_repository.dart';
import 'package:marketplacemada/features/admin/data/datasources/vendeur_admin_datasource.dart';

class VendeurAdminRepositoryImpl implements VendeurAdminRepository {
  final VendeurAdminRemoteDataSource remoteDataSource;

  VendeurAdminRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Map<String, dynamic>>> getVendeursEnAttente() {
    return remoteDataSource.getVendeursEnAttente();
  }

  @override
  Future<void> updateStatutVendeur(String idVendeur, String nouveauStatut) {
    return remoteDataSource.updateStatutVendeur(idVendeur, nouveauStatut);
  }
}
