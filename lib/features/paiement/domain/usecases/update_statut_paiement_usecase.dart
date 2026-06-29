import 'package:marketplacemada/features/paiement/domain/entities/paiement_entity.dart';
import 'package:marketplacemada/features/paiement/domain/repositories/paiement_repository.dart';

class UpdateStatutPaiementUseCase {
  final PaiementRepository repository;

  UpdateStatutPaiementUseCase(this.repository);

  Future<PaiementEntity> call(int idPaiement, StatutPaiement nouveauStatut) {
    return repository.updateStatutPaiement(idPaiement, nouveauStatut);
  }
}
