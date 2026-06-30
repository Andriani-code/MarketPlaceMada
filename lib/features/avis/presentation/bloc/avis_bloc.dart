import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/features/avis/domain/usecases/add_avis_usecase.dart';
import 'package:marketplacemada/features/avis/domain/usecases/get_avis_by_produit_usecase.dart';
import 'package:marketplacemada/features/avis/domain/usecases/has_client_reviewed_usecase.dart';
import 'package:marketplacemada/features/avis/presentation/bloc/avis_event.dart';
import 'package:marketplacemada/features/avis/presentation/bloc/avis_state.dart';
import 'package:marketplacemada/shared/utils/network_error_helper.dart';

class AvisBloc extends Bloc<AvisEvent, AvisState> {
  final GetAvisByProduitUseCase getAvisByProduitUseCase;
  final AddAvisUseCase addAvisUseCase;
  final HasClientReviewedUseCase hasClientReviewedUseCase;

  AvisBloc({
    required this.getAvisByProduitUseCase,
    required this.addAvisUseCase,
    required this.hasClientReviewedUseCase,
  }) : super(AvisInitial()) {
    on<LoadAvis>(_onLoadAvis);
    on<AddAvis>(_onAddAvis);
    on<CheckClientReview>(_onCheckClientReview);
  }

  Future<void> _onLoadAvis(LoadAvis event, Emitter<AvisState> emit) async {
    emit(AvisLoading());
    try {
      final avis = await getAvisByProduitUseCase(event.idProduit);
      emit(AvisLoaded(avis: avis, hasReviewed: false));
    } catch (e) {
      emit(AvisError(mapErrorToMessage(e, "Erreur lors du chargement des avis.")));
    }
  }

  Future<void> _onAddAvis(AddAvis event, Emitter<AvisState> emit) async {
    emit(AvisLoading());
    try {
      final avis = await addAvisUseCase(
        note: event.note,
        commentaire: event.commentaire,
        idClient: event.idClient,
        idProduit: event.idProduit,
      );
      emit(AvisAdded(avis));
    } catch (e) {
      emit(AvisError(mapErrorToMessage(e, "Erreur lors de l'ajout de l'avis.")));
    }
  }

  Future<void> _onCheckClientReview(CheckClientReview event, Emitter<AvisState> emit) async {
    try {
      final hasReviewed = await hasClientReviewedUseCase(event.idProduit, event.idClient);
      if (state is AvisLoaded) {
        emit(AvisLoaded(avis: (state as AvisLoaded).avis, hasReviewed: hasReviewed));
      }
    } catch (_) {}
  }
}
