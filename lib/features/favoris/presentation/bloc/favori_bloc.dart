import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/features/favoris/domain/entities/favori_entity.dart';
import 'package:marketplacemada/features/favoris/domain/entities/favori_vendeur_entity.dart';
import 'package:marketplacemada/features/favoris/domain/usecases/get_favoris_usecase.dart';
import 'package:marketplacemada/features/favoris/domain/usecases/toggle_favori_usecase.dart';
import 'package:marketplacemada/features/favoris/domain/usecases/check_favori_usecase.dart';
import 'package:marketplacemada/features/favoris/domain/usecases/get_favoris_vendeurs_usecase.dart';
import 'package:marketplacemada/features/favoris/domain/usecases/toggle_favori_vendeur_usecase.dart';
import 'package:marketplacemada/features/favoris/domain/usecases/check_favori_vendeur_usecase.dart';
import 'package:marketplacemada/features/favoris/presentation/bloc/favori_event.dart';
import 'package:marketplacemada/features/favoris/presentation/bloc/favori_state.dart';
import 'package:marketplacemada/shared/utils/network_error_helper.dart';

class FavoriBloc extends Bloc<FavoriEvent, FavoriState> {
  final GetFavorisUseCase getFavorisUseCase;
  final ToggleFavoriUseCase toggleFavoriUseCase;
  final CheckFavoriUseCase checkFavoriUseCase;
  final GetFavorisVendeursUseCase getFavorisVendeursUseCase;
  final ToggleFavoriVendeurUseCase toggleFavoriVendeurUseCase;
  final CheckFavoriVendeurUseCase checkFavoriVendeurUseCase;

  FavoriBloc({
    required this.getFavorisUseCase,
    required this.toggleFavoriUseCase,
    required this.checkFavoriUseCase,
    required this.getFavorisVendeursUseCase,
    required this.toggleFavoriVendeurUseCase,
    required this.checkFavoriVendeurUseCase,
  }) : super(FavoriInitial()) {
    // Produits
    on<LoadFavoris>(_onLoadFavoris);
    on<ToggleFavori>(_onToggleFavori);
    on<CheckFavori>(_onCheckFavori);
    // Vendeurs
    on<LoadFavorisVendeurs>(_onLoadFavorisVendeurs);
    on<ToggleFavoriVendeur>(_onToggleFavoriVendeur);
    on<CheckFavoriVendeur>(_onCheckFavoriVendeur);
    on<ClearFavoris>(_onClearFavoris);
  }

  // ========== PRODUITS ==========

  Future<void> _onLoadFavoris(
    LoadFavoris event,
    Emitter<FavoriState> emit,
  ) async {
    emit(FavoriLoading());
    try {
      final favoris = await getFavorisUseCase(event.idClient);
      final currentVendeurs = state is FavoriLoaded
          ? (state as FavoriLoaded).favorisVendeurs
          : <FavoriVendeurEntity>[];
      emit(FavoriLoaded(favoris: favoris, favorisVendeurs: currentVendeurs));
    } catch (e) {
      emit(FavoriError(mapErrorToMessage(e, 'Erreur lors du chargement des favoris.')));
    }
  }

  Future<void> _onToggleFavori(
    ToggleFavori event,
    Emitter<FavoriState> emit,
  ) async {
    try {
      await toggleFavoriUseCase(event.idClient, event.idProduit);
      final favoris = await getFavorisUseCase(event.idClient);
      final currentVendeurs = state is FavoriLoaded
          ? (state as FavoriLoaded).favorisVendeurs
          : <FavoriVendeurEntity>[];
      emit(FavoriLoaded(favoris: favoris, favorisVendeurs: currentVendeurs));
    } catch (e) {
      emit(FavoriError(mapErrorToMessage(e, 'Erreur lors de la mise à jour des favoris.')));
    }
  }

  Future<void> _onCheckFavori(
    CheckFavori event,
    Emitter<FavoriState> emit,
  ) async {
    try {
      final isFav = await checkFavoriUseCase(event.idClient, event.idProduit);
      final currentFavoris = state is FavoriLoaded
          ? (state as FavoriLoaded).favoris
          : <FavoriEntity>[];
      final currentVendeurs = state is FavoriLoaded
          ? (state as FavoriLoaded).favorisVendeurs
          : <FavoriVendeurEntity>[];
      emit(FavoriLoaded(
        favoris: currentFavoris,
        favorisVendeurs: currentVendeurs,
        isFavori: isFav,
      ));
    } catch (e) {
      emit(FavoriError(mapErrorToMessage(e, 'Erreur lors de la vérification.')));
    }
  }

  // ========== VENDEURS ==========

  Future<void> _onLoadFavorisVendeurs(
    LoadFavorisVendeurs event,
    Emitter<FavoriState> emit,
  ) async {
    emit(FavoriLoading());
    try {
      final vendeurs = await getFavorisVendeursUseCase(event.idClient);
      final currentFavoris = state is FavoriLoaded
          ? (state as FavoriLoaded).favoris
          : <FavoriEntity>[];
      emit(FavoriLoaded(favoris: currentFavoris, favorisVendeurs: vendeurs));
    } catch (e) {
      emit(FavoriError(mapErrorToMessage(e, 'Erreur lors du chargement des favoris vendeurs.')));
    }
  }

  Future<void> _onToggleFavoriVendeur(
    ToggleFavoriVendeur event,
    Emitter<FavoriState> emit,
  ) async {
    try {
      await toggleFavoriVendeurUseCase(event.idClient, event.idVendeur);
      final vendeurs = await getFavorisVendeursUseCase(event.idClient);
      final currentFavoris = state is FavoriLoaded
          ? (state as FavoriLoaded).favoris
          : <FavoriEntity>[];
      emit(FavoriLoaded(favoris: currentFavoris, favorisVendeurs: vendeurs));
    } catch (e) {
      emit(FavoriError(mapErrorToMessage(e, 'Erreur lors de la mise à jour des favoris vendeurs.')));
    }
  }

  Future<void> _onCheckFavoriVendeur(
    CheckFavoriVendeur event,
    Emitter<FavoriState> emit,
  ) async {
    try {
      final isFav = await checkFavoriVendeurUseCase(
        event.idClient,
        event.idVendeur,
      );
      final currentFavoris = state is FavoriLoaded
          ? (state as FavoriLoaded).favoris
          : <FavoriEntity>[];
      final currentVendeurs = state is FavoriLoaded
          ? (state as FavoriLoaded).favorisVendeurs
          : <FavoriVendeurEntity>[];
      emit(FavoriLoaded(
        favoris: currentFavoris,
        favorisVendeurs: currentVendeurs,
        isFavoriVendeur: isFav,
      ));
    } catch (e) {
      emit(FavoriError(mapErrorToMessage(e, 'Erreur lors de la vérification du vendeur.')));
    }
  }

  // ========== GLOBAL ==========

  Future<void> _onClearFavoris(
    ClearFavoris event,
    Emitter<FavoriState> emit,
  ) async {
    emit(const FavoriLoaded(favoris: [], favorisVendeurs: []));
  }
}
