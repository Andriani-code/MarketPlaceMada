import 'package:equatable/equatable.dart';

abstract class FavoriEvent extends Equatable {
  const FavoriEvent();

  @override
  List<Object?> get props => [];
}

class LoadFavoris extends FavoriEvent {
  final String idClient;

  const LoadFavoris(this.idClient);

  @override
  List<Object?> get props => [idClient];
}

class ToggleFavori extends FavoriEvent {
  final String idClient;
  final int idProduit;

  const ToggleFavori({required this.idClient, required this.idProduit});

  @override
  List<Object?> get props => [idClient, idProduit];
}

class CheckFavori extends FavoriEvent {
  final String idClient;
  final int idProduit;

  const CheckFavori({required this.idClient, required this.idProduit});

  @override
  List<Object?> get props => [idClient, idProduit];
}
