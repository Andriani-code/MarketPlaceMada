import 'package:marketplacemada/features/favoris/domain/repositories/favori_repository.dart';

class ToggleFavoriUseCase {
  final FavoriRepository repository;

  ToggleFavoriUseCase(this.repository);

  Future<void> call(String idClient, int idProduit) {
    return repository.toggleFavori(idClient, idProduit);
  }
}
