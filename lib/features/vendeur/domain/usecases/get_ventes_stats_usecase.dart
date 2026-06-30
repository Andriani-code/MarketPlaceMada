import 'package:marketplacemada/features/vendeur/domain/entities/vente_stat_entity.dart';
import 'package:marketplacemada/features/vendeur/domain/repositories/vendeur_repository.dart';

class GetVentesStatsUseCase {
  final VendeurRepository repository;

  GetVentesStatsUseCase(this.repository);

  Future<VenteStatEntity> call(String idVendeur) async {
    return await repository.getVentesStats(idVendeur);
  }
}
