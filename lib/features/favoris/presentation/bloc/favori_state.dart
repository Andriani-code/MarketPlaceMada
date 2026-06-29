import 'package:equatable/equatable.dart';
import 'package:marketplacemada/features/favoris/domain/entities/favori_entity.dart';
import 'package:marketplacemada/features/favoris/domain/entities/favori_vendeur_entity.dart';

abstract class FavoriState extends Equatable {
  const FavoriState();

  @override
  List<Object?> get props => [];
}

class FavoriInitial extends FavoriState {}

class FavoriLoading extends FavoriState {}

class FavoriLoaded extends FavoriState {
  final List<FavoriEntity> favoris;
  final List<FavoriVendeurEntity> favorisVendeurs;
  final bool? isFavori;
  final bool? isFavoriVendeur;

  const FavoriLoaded({
    required this.favoris,
    this.favorisVendeurs = const [],
    this.isFavori,
    this.isFavoriVendeur,
  });

  @override
  List<Object?> get props => [favoris, favorisVendeurs, isFavori, isFavoriVendeur];
}

class FavoriError extends FavoriState {
  final String message;

  const FavoriError(this.message);

  @override
  List<Object?> get props => [message];
}
