import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/features/favoris/domain/entities/favori_entity.dart';
import 'package:marketplacemada/features/favoris/domain/usecases/get_favoris_usecase.dart';
import 'package:marketplacemada/features/favoris/domain/usecases/toggle_favori_usecase.dart';
import 'package:marketplacemada/features/favoris/domain/usecases/check_favori_usecase.dart';
import 'package:marketplacemada/features/favoris/presentation/bloc/favori_event.dart';
import 'package:marketplacemada/features/favoris/presentation/bloc/favori_state.dart';

class FavoriBloc extends Bloc<FavoriEvent, FavoriState> {
  final GetFavorisUseCase getFavorisUseCase;
  final ToggleFavoriUseCase toggleFavoriUseCase;
  final CheckFavoriUseCase checkFavoriUseCase;

  FavoriBloc({
    required this.getFavorisUseCase,
    required this.toggleFavoriUseCase,
    required this.checkFavoriUseCase,
  }) : super(FavoriInitial()) {
    on<LoadFavoris>(_onLoadFavoris);
    on<ToggleFavori>(_onToggleFavori);
    on<CheckFavori>(_onCheckFavori);
  }

  Future<void> _onLoadFavoris(
    LoadFavoris event,
    Emitter<FavoriState> emit,
  ) async {
    emit(FavoriLoading());
    try {
      final favoris = await getFavorisUseCase(event.idClient);
      emit(FavoriLoaded(favoris: favoris));
    } catch (e) {
      emit(FavoriError('Erreur lors du chargement des favoris.'));
    }
  }

  Future<void> _onToggleFavori(
    ToggleFavori event,
    Emitter<FavoriState> emit,
  ) async {
    try {
      await toggleFavoriUseCase(event.idClient, event.idProduit);
      // Reload favorites after toggle
      final favoris = await getFavorisUseCase(event.idClient);
      emit(FavoriLoaded(favoris: favoris));
    } catch (e) {
      emit(FavoriError('Erreur lors de la mise à jour des favoris.'));
    }
  }

  Future<void> _onCheckFavori(
    CheckFavori event,
    Emitter<FavoriState> emit,
  ) async {
    try {
      final isFav = await checkFavoriUseCase(event.idClient, event.idProduit);
      // Preserve existing favoris list if loaded
      final currentFavoris = state is FavoriLoaded
          ? (state as FavoriLoaded).favoris
          : <FavoriEntity>[];
      emit(FavoriLoaded(favoris: currentFavoris, isFavori: isFav));
    } catch (e) {
      emit(FavoriError('Erreur lors de la vérification.'));
    }
  }
}
