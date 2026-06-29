import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/shared/utils/network_error_helper.dart';
import 'package:marketplacemada/features/produits/domain/usecases/get_produits_populaires_usecase.dart';
import 'package:marketplacemada/features/produits/domain/usecases/get_produits_by_categorie_usecase.dart';
import 'package:marketplacemada/features/produits/domain/usecases/search_produits_usecase.dart';
import 'package:marketplacemada/features/produits/presentation/bloc/produit_event.dart';
import 'package:marketplacemada/features/produits/presentation/bloc/produit_state.dart';

class ProduitBloc extends Bloc<ProduitEvent, ProduitState> {
  final GetProduitsPopulairesUseCase getProduitsPopulairesUseCase;
  final GetProduitsByCategorieUseCase getProduitsByCategorieUseCase;
  final SearchProduitsUseCase searchProduitsUseCase;

  ProduitBloc({
    required this.getProduitsPopulairesUseCase,
    required this.getProduitsByCategorieUseCase,
    required this.searchProduitsUseCase,
  }) : super(ProduitInitial()) {
    on<LoadProduitsPopulaires>(_onLoadProduitsPopulaires);
    on<LoadProduitsByCategorie>(_onLoadProduitsByCategorie);
    on<SearchProduits>(_onSearchProduits);
  }

  Future<void> _onLoadProduitsPopulaires(
    LoadProduitsPopulaires event,
    Emitter<ProduitState> emit,
  ) async {
    emit(ProduitLoading());
    try {
      final produits = await getProduitsPopulairesUseCase(limit: event.limit);
      emit(ProduitLoaded(produits: produits));
    } catch (e) {
      emit(ProduitError(mapErrorToMessage(
        e,
        'Erreur lors du chargement des produits.',
      )));
    }
  }

  Future<void> _onLoadProduitsByCategorie(
    LoadProduitsByCategorie event,
    Emitter<ProduitState> emit,
  ) async {
    emit(ProduitLoading());
    try {
      final produits = await getProduitsByCategorieUseCase(
        event.idCategorie,
        limit: event.limit,
      );
      emit(ProduitLoaded(produits: produits));
    } catch (e) {
      emit(ProduitError(mapErrorToMessage(
        e,
        'Erreur lors du chargement des produits.',
      )));
    }
  }

  Future<void> _onSearchProduits(
    SearchProduits event,
    Emitter<ProduitState> emit,
  ) async {
    emit(ProduitLoading());
    try {
      final produits = await searchProduitsUseCase(
        event.query,
        limit: event.limit,
      );
      emit(ProduitLoaded(produits: produits));
    } catch (e) {
      emit(ProduitError(mapErrorToMessage(
        e,
        'Erreur lors de la recherche.',
      )));
    }
  }
}
