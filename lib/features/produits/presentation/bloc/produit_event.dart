import 'package:equatable/equatable.dart';

abstract class ProduitEvent extends Equatable {
  const ProduitEvent();

  @override
  List<Object?> get props => [];
}

class LoadProduitsPopulaires extends ProduitEvent {
  final int limit;

  const LoadProduitsPopulaires({this.limit = 10});

  @override
  List<Object?> get props => [limit];
}

class LoadProduitsByCategorie extends ProduitEvent {
  final int idCategorie;
  final int limit;

  const LoadProduitsByCategorie(this.idCategorie, {this.limit = 50});

  @override
  List<Object?> get props => [idCategorie, limit];
}

class SearchProduits extends ProduitEvent {
  final String query;
  final int limit;

  const SearchProduits(this.query, {this.limit = 20});

  @override
  List<Object?> get props => [query, limit];
}

class LoadProduitDetails extends ProduitEvent {
  final int idProduit;

  const LoadProduitDetails(this.idProduit);

  @override
  List<Object?> get props => [idProduit];
}
