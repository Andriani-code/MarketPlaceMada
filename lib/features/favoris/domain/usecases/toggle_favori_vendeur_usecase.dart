import 'package:marketplacemada/features/favoris/domain/repositories/favori_repository.dart';

class ToggleFavoriVendeurUseCase {
  final FavoriRepository repository;

  ToggleFavoriVendeurUseCase(this.repository);

  Future<void> call(String idClient, String idVendeur) {
    return repository.toggleFavoriVendeur(idClient, idVendeur);
  }
}
