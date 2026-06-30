import 'package:marketplacemada/features/vendeur/domain/repositories/vendeur_repository.dart';

class GetVentesStatsUseCase {
  final VendeurRepository repository;

  GetVentesStatsUseCase(this.repository);

  Future<dynamic> call(String idVendeur) async {
    return await repository.getVentesStats(idVendeur);
  }
}
