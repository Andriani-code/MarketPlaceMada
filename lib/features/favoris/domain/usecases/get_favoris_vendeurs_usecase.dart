import 'package:marketplacemada/features/favoris/domain/entities/favori_vendeur_entity.dart';
import 'package:marketplacemada/features/favoris/domain/repositories/favori_repository.dart';

class GetFavorisVendeursUseCase {
  final FavoriRepository repository;

  GetFavorisVendeursUseCase(this.repository);

  Future<List<FavoriVendeurEntity>> call(String idClient) {
    return repository.getFavorisVendeurs(idClient);
  }
}
