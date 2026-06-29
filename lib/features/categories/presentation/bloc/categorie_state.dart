import 'package:equatable/equatable.dart';
import 'package:marketplacemada/features/categories/domain/entities/categorie_entity.dart';

abstract class CategorieState extends Equatable {
  const CategorieState();

  @override
  List<Object?> get props => [];
}

class CategorieInitial extends CategorieState {}

class CategorieLoading extends CategorieState {}

class CategorieLoaded extends CategorieState {
  final List<CategorieEntity> categories;

  const CategorieLoaded({required this.categories});

  @override
  List<Object?> get props => [categories];
}

class CategorieError extends CategorieState {
  final String message;

  const CategorieError(this.message);

  @override
  List<Object?> get props => [message];
}
