import 'package:marketplacemada/features/paiement/domain/entities/paiement_entity.dart';
import 'package:marketplacemada/features/paiement/domain/repositories/paiement_repository.dart';

class GetPaiementsEnAttenteUseCase {
  final PaiementRepository repository;

  GetPaiementsEnAttenteUseCase(this.repository);

  Future<List<PaiementEntityWithCommande>> call(String idArtisan) {
    return repository.getPaiementsEnAttente(idArtisan);
  }
}
