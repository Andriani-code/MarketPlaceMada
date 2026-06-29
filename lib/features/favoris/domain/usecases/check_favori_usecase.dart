import 'package:marketplacemada/features/favoris/domain/repositories/favori_repository.dart';

class CheckFavoriUseCase {
  final FavoriRepository repository;

  CheckFavoriUseCase(this.repository);

  Future<bool> call(String idClient, int idProduit) {
    return repository.isFavori(idClient, idProduit);
  }
}
