import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/shared/utils/network_error_helper.dart';
import 'package:marketplacemada/features/produits/domain/usecases/get_produits_populaires_usecase.dart';
import 'package:marketplacemada/features/produits/domain/usecases/get_produits_by_categorie_usecase.dart';
import 'package:marketplacemada/features/produits/domain/usecases/search_produits_usecase.dart';
import 'package:marketplacemada/features/produits/domain/usecases/get_produit_by_id_usecase.dart';
import 'package:marketplacemada/features/produits/presentation/bloc/produit_event.dart';
import 'package:marketplacemada/features/produits/presentation/bloc/produit_state.dart';

class ProduitBloc extends Bloc<ProduitEvent, ProduitState> {
  final GetProduitsPopulairesUseCase getProduitsPopulairesUseCase;
  final GetProduitsByCategorieUseCase getProduitsByCategorieUseCase;
  final SearchProduitsUseCase searchProduitsUseCase;
  final GetProduitByIdUseCase getProduitByIdUseCase;

  ProduitBloc({
    required this.getProduitsPopulairesUseCase,
    required this.getProduitsByCategorieUseCase,
    required this.searchProduitsUseCase,
    required this.getProduitByIdUseCase,
  }) : super(ProduitInitial()) {
    on<LoadProduitsPopulaires>(_onLoadProduitsPopulaires);
    on<LoadProduitsByCategorie>(_onLoadProduitsByCategorie);
    on<SearchProduits>(_onSearchProduits);
    on<LoadProduitDetails>(_onLoadProduitDetails);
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

  Future<void> _onLoadProduitDetails(
    LoadProduitDetails event,
    Emitter<ProduitState> emit,
  ) async {
    emit(ProduitLoading());
    try {
      final produit = await getProduitByIdUseCase.execute(event.idProduit);
      if (produit != null) {
        emit(ProduitDetailLoaded(produit: produit));
      } else {
        emit(ProduitDetailError('Produit non trouvé.'));
      }
    } catch (e) {
      emit(ProduitDetailError(mapErrorToMessage(
        e,
        'Erreur lors du chargement des détails du produit.',
      )));
    }
  }
}
