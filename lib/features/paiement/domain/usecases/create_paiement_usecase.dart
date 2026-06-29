import 'package:marketplacemada/features/paiement/domain/entities/paiement_entity.dart';
import 'package:marketplacemada/features/paiement/domain/repositories/paiement_repository.dart';

class CreatePaiementUseCase {
  final PaiementRepository repository;

  CreatePaiementUseCase(this.repository);

  Future<PaiementEntity> call({
    required double montant,
    required String modePaiement,
  }) {
    return repository.createPaiement(
      montant: montant,
      modePaiement: modePaiement,
    );
  }
}
