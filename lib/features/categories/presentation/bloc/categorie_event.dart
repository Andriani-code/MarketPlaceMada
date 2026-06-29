import 'package:equatable/equatable.dart';

abstract class CategorieEvent extends Equatable {
  const CategorieEvent();

  @override
  List<Object?> get props => [];
}

class LoadCategories extends CategorieEvent {
  const LoadCategories();
}
