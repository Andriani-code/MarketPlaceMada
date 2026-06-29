import 'package:marketplacemada/features/favoris/domain/repositories/favori_repository.dart';

class CheckFavoriVendeurUseCase {
  final FavoriRepository repository;

  CheckFavoriVendeurUseCase(this.repository);

  Future<bool> call(String idClient, String idVendeur) {
    return repository.isFavoriVendeur(idClient, idVendeur);
  }
}
