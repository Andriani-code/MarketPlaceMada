import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/shared/utils/network_error_helper.dart';
import 'package:marketplacemada/features/categories/domain/usecases/get_categories_usecase.dart';
import 'package:marketplacemada/features/categories/presentation/bloc/categorie_event.dart';
import 'package:marketplacemada/features/categories/presentation/bloc/categorie_state.dart';

class CategorieBloc extends Bloc<CategorieEvent, CategorieState> {
  final GetCategoriesUseCase getCategoriesUseCase;

  CategorieBloc({required this.getCategoriesUseCase}) : super(CategorieInitial()) {
    on<LoadCategories>(_onLoadCategories);
  }

  Future<void> _onLoadCategories(
    LoadCategories event,
    Emitter<CategorieState> emit,
  ) async {
    emit(CategorieLoading());
    try {
      final categories = await getCategoriesUseCase();
      emit(CategorieLoaded(categories: categories));
    } catch (e) {
      emit(CategorieError(mapErrorToMessage(
        e,
        'Erreur lors du chargement des catégories.',
      )));
    }
  }
}
