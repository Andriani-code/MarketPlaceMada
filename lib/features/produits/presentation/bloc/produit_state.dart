import 'package:equatable/equatable.dart';
import 'package:marketplacemada/features/produits/domain/entities/produit_entity.dart';

abstract class ProduitState extends Equatable {
  const ProduitState();

  @override
  List<Object?> get props => [];
}

class ProduitInitial extends ProduitState {}

class ProduitLoading extends ProduitState {}

class ProduitLoaded extends ProduitState {
  final List<ProduitEntity> produits;

  const ProduitLoaded({required this.produits});

  @override
  List<Object?> get props => [produits];
}

class ProduitError extends ProduitState {
  final String message;

  const ProduitError(this.message);

  @override
  List<Object?> get props => [message];
}

class ProduitDetailLoaded extends ProduitState {
  final ProduitEntity produit;

  const ProduitDetailLoaded({required this.produit});

  @override
  List<Object?> get props => [produit];
}

class ProduitDetailError extends ProduitState {
  final String message;

  const ProduitDetailError(this.message);

  @override
  List<Object?> get props => [message];
}
