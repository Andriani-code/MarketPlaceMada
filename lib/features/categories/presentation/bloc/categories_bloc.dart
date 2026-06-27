import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/category_repository_impl.dart';
import 'categories_event.dart';
import 'categories_state.dart';

class CategoriesBloc extends Bloc<CategoriesEvent, CategoriesState> {
  final CategoryRepository repository;

  CategoriesBloc(this.repository) : super(CategoriesInitial()) {
    on<LoadCategories>(_onLoadCategories);
  }

  Future<void> _onLoadCategories(
    LoadCategories event,
    Emitter<CategoriesState> emit,
  ) async {
    emit(CategoriesLoading());
    try {
      final categories = await repository.getAllCategories();
      final featuredCategories = await repository.getFeaturedCategories();
      emit(CategoriesLoaded(categories: categories, featuredCategories: featuredCategories));
    } catch (e) {
      emit(CategoriesError(e.toString()));
    }
  }
}
