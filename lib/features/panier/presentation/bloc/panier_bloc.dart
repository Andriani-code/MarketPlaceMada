import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/shared/utils/network_error_helper.dart';
import 'package:marketplacemada/features/panier/domain/usecases/get_panier_usecase.dart';
import 'package:marketplacemada/features/panier/domain/usecases/add_panier_usecase.dart';
import 'package:marketplacemada/features/panier/domain/usecases/remove_panier_usecase.dart';
import 'package:marketplacemada/features/panier/domain/usecases/update_quantite_usecase.dart';
import 'package:marketplacemada/features/panier/domain/usecases/clear_panier_usecase.dart';
import 'package:marketplacemada/features/panier/presentation/bloc/panier_event.dart';
import 'package:marketplacemada/features/panier/presentation/bloc/panier_state.dart';

class PanierBloc extends Bloc<PanierEvent, PanierState> {
  final GetPanierUseCase getPanierUseCase;
  final AddPanierUseCase addPanierUseCase;
  final RemovePanierUseCase removePanierUseCase;
  final UpdateQuantiteUseCase updateQuantiteUseCase;
  final ClearPanierUseCase clearPanierUseCase;

  PanierBloc({
    required this.getPanierUseCase,
    required this.addPanierUseCase,
    required this.removePanierUseCase,
    required this.updateQuantiteUseCase,
    required this.clearPanierUseCase,
  }) : super(PanierInitial()) {
    on<LoadPanier>(_onLoadPanier);
    on<AddToPanier>(_onAddToPanier);
    on<RemoveFromPanier>(_onRemoveFromPanier);
    on<UpdateQuantite>(_onUpdateQuantite);
    on<ClearPanier>(_onClearPanier);
    on<AddToPanierWithCheck>(_onAddToPanierWithCheck);
    on<ResetPanier>(_onResetPanier);
  }

  Future<void> _reloadAndEmit(String idClient, Emitter<PanierState> emit) async {
    try {
      final panier = await getPanierUseCase(idClient);
      final total = panier.fold<double>(
        0,
        (sum, item) => sum + (item.prixProduit ?? 0) * item.quantite,
      );
      emit(PanierLoaded(panier: panier, total: total));
    } catch (e) {
      emit(PanierError(mapErrorToMessage(e, 'Erreur lors du chargement du panier.')));
    }
  }

  Future<void> _onLoadPanier(
    LoadPanier event,
    Emitter<PanierState> emit,
  ) async {
    emit(PanierLoading());
    await _reloadAndEmit(event.idClient, emit);
  }

  Future<void> _onAddToPanier(
    AddToPanier event,
    Emitter<PanierState> emit,
  ) async {
    try {
      await addPanierUseCase(
        event.idClient,
        event.idProduit,
        quantite: event.quantite,
      );
      await _reloadAndEmit(event.idClient, emit);
    } catch (e) {
      emit(PanierError(mapErrorToMessage(e, "Erreur lors de l'ajout au panier.")));
    }
  }

  Future<void> _onRemoveFromPanier(
    RemoveFromPanier event,
    Emitter<PanierState> emit,
  ) async {
    try {
      await removePanierUseCase(event.idClient, event.idProduit);
      await _reloadAndEmit(event.idClient, emit);
    } catch (e) {
      emit(PanierError(mapErrorToMessage(e, 'Erreur lors du retrait du panier.')));
    }
  }

  Future<void> _onUpdateQuantite(
    UpdateQuantite event,
    Emitter<PanierState> emit,
  ) async {
    try {
      await updateQuantiteUseCase(
        event.idClient,
        event.idProduit,
        event.quantite,
      );
      await _reloadAndEmit(event.idClient, emit);
    } catch (e) {
      emit(PanierError(mapErrorToMessage(e, 'Erreur lors de la mise à jour.')));
    }
  }

  Future<void> _onClearPanier(
    ClearPanier event,
    Emitter<PanierState> emit,
  ) async {
    try {
      await clearPanierUseCase(event.idClient);
      emit(const PanierLoaded(panier: []));
    } catch (e) {
      emit(PanierError(mapErrorToMessage(e, 'Erreur lors du vidage du panier.')));
    }
  }

  Future<void> _onAddToPanierWithCheck(
    AddToPanierWithCheck event,
    Emitter<PanierState> emit,
  ) async {
    // Vérifier si le panier contient déjà des articles d'un autre artisan
    if (state is PanierLoaded && event.idVendeur != null) {
      final panier = (state as PanierLoaded).panier;
      if (panier.isNotEmpty) {
        final existingVendeur = panier.first.idVendeur;
        if (existingVendeur != null && existingVendeur != event.idVendeur) {
          emit(PanierVendorConflict(
            idClient: event.idClient,
            idProduit: event.idProduit,
            quantite: event.quantite,
            nouveauVendeurId: event.idVendeur,
          ));
          return;
        }
      }
    }
    // Pas de conflit → ajout normal
    await _onAddToPanier(
      AddToPanier(
        idClient: event.idClient,
        idProduit: event.idProduit,
        quantite: event.quantite,
      ),
      emit,
    );
  }

  Future<void> _onResetPanier(
    ResetPanier event,
    Emitter<PanierState> emit,
  ) async {
    emit(const PanierLoaded(panier: []));
  }
}
