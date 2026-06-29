import 'package:marketplacemada/features/favoris/domain/entities/favori_entity.dart';
import 'package:marketplacemada/features/favoris/domain/repositories/favori_repository.dart';

class GetFavorisUseCase {
  final FavoriRepository repository;

  GetFavorisUseCase(this.repository);

  Future<List<FavoriEntity>> call(String idClient) {
    return repository.getFavoris(idClient);
  }
}
