import 'package:marketplacemada/features/paiement/domain/entities/paiement_entity.dart';
import 'package:marketplacemada/features/paiement/domain/repositories/paiement_repository.dart';

class GetCompteMobileMoneyUseCase {
  final PaiementRepository repository;

  GetCompteMobileMoneyUseCase(this.repository);

  Future<CompteMobileMoneyEntity> call(String idVendeur) {
    return repository.getCompteMobileMoney(idVendeur);
  }
}
