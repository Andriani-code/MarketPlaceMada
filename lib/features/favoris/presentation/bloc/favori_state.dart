import 'package:equatable/equatable.dart';
import 'package:marketplacemada/features/favoris/domain/entities/favori_entity.dart';

abstract class FavoriState extends Equatable {
  const FavoriState();

  @override
  List<Object?> get props => [];
}

class FavoriInitial extends FavoriState {}

class FavoriLoading extends FavoriState {}

class FavoriLoaded extends FavoriState {
  final List<FavoriEntity> favoris;
  final bool? isFavori;

  const FavoriLoaded({required this.favoris, this.isFavori});

  @override
  List<Object?> get props => [favoris, isFavori];
}

class FavoriError extends FavoriState {
  final String message;

  const FavoriError(this.message);

  @override
  List<Object?> get props => [message];
}
