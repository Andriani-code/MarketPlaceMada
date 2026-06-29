import 'package:marketplacemada/features/paiement/domain/entities/paiement_entity.dart';
import 'package:marketplacemada/features/paiement/domain/repositories/paiement_repository.dart';

class EnregistrerPreuveUseCase {
  final PaiementRepository repository;

  EnregistrerPreuveUseCase(this.repository);

  Future<PaiementEntity> call({
    required int idPaiement,
    required String numeroExpediteur,
    required String referenceTransaction,
    String? captureUrl,
  }) {
    return repository.enregistrerPreuve(
      idPaiement: idPaiement,
      numeroExpediteur: numeroExpediteur,
      referenceTransaction: referenceTransaction,
      captureUrl: captureUrl,
    );
  }
}
