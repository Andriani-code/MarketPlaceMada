import 'package:equatable/equatable.dart';

abstract class FavoriEvent extends Equatable {
  const FavoriEvent();

  @override
  List<Object?> get props => [];
}

// ========== PRODUITS ==========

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

// ========== VENDEURS ==========

class LoadFavorisVendeurs extends FavoriEvent {
  final String idClient;

  const LoadFavorisVendeurs(this.idClient);

  @override
  List<Object?> get props => [idClient];
}

class ToggleFavoriVendeur extends FavoriEvent {
  final String idClient;
  final String idVendeur;

  const ToggleFavoriVendeur({
    required this.idClient,
    required this.idVendeur,
  });

  @override
  List<Object?> get props => [idClient, idVendeur];
}

class CheckFavoriVendeur extends FavoriEvent {
  final String idClient;
  final String idVendeur;

  const CheckFavoriVendeur({
    required this.idClient,
    required this.idVendeur,
  });

  @override
  List<Object?> get props => [idClient, idVendeur];
}

// ========== GLOBAL ==========

class ClearFavoris extends FavoriEvent {
  const ClearFavoris();
}
