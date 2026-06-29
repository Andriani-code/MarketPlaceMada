import 'package:marketplacemada/features/profile/domain/entities/adresse_entity.dart';
import 'package:marketplacemada/features/profile/domain/repositories/adresse_repository.dart';

class GetAdressesUseCase {
  final AdresseRepository repository;

  GetAdressesUseCase(this.repository);

  Future<List<AdresseEntity>> call(String idClient) async {
    return await repository.getAdresses(idClient);
  }
}
