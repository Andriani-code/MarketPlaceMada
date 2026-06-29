import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/features/paiement/domain/usecases/create_paiement_usecase.dart';
import 'package:marketplacemada/features/paiement/domain/usecases/enregistrer_preuve_usecase.dart';
import 'package:marketplacemada/features/paiement/domain/usecases/get_paiements_en_attente_usecase.dart';
import 'package:marketplacemada/features/paiement/domain/usecases/update_statut_paiement_usecase.dart';
import 'package:marketplacemada/features/paiement/domain/usecases/get_compte_mobile_money_usecase.dart';
import 'package:marketplacemada/features/paiement/presentation/bloc/paiement_event.dart';
import 'package:marketplacemada/features/paiement/presentation/bloc/paiement_state.dart';
import 'package:marketplacemada/shared/utils/network_error_helper.dart';

class PaiementBloc extends Bloc<PaiementEvent, PaiementState> {
  final CreatePaiementUseCase createPaiementUseCase;
  final EnregistrerPreuveUseCase enregistrerPreuveUseCase;
  final GetPaiementsEnAttenteUseCase getPaiementsEnAttenteUseCase;
  final UpdateStatutPaiementUseCase updateStatutPaiementUseCase;
  final GetCompteMobileMoneyUseCase getCompteMobileMoneyUseCase;

  PaiementBloc({
    required this.createPaiementUseCase,
    required this.enregistrerPreuveUseCase,
    required this.getPaiementsEnAttenteUseCase,
    required this.updateStatutPaiementUseCase,
    required this.getCompteMobileMoneyUseCase,
  }) : super(PaiementInitial()) {
    on<CreatePaiement>(_onCreatePaiement);
    on<GetCompteMobileMoney>(_onGetCompteMobileMoney);
    on<EnregistrerPreuve>(_onEnregistrerPreuve);
    on<GetPaiementsEnAttente>(_onGetPaiementsEnAttente);
    on<UpdateStatutPaiement>(_onUpdateStatutPaiement);
    on<ResetPaiement>((event, emit) => emit(PaiementInitial()));
  }

  Future<void> _onCreatePaiement(
    CreatePaiement event,
    Emitter<PaiementState> emit,
  ) async {
    emit(PaiementLoading());
    try {
      final paiement = await createPaiementUseCase(
        montant: event.montant,
        modePaiement: event.modePaiement,
      );
      emit(PaiementCreated(paiement));
    } catch (e) {
      emit(PaiementError(
        mapErrorToMessage(e, 'Erreur lors de la création du paiement.'),
      ));
    }
  }

  Future<void> _onGetCompteMobileMoney(
    GetCompteMobileMoney event,
    Emitter<PaiementState> emit,
  ) async {
    emit(PaiementLoading());
    try {
      final compte = await getCompteMobileMoneyUseCase(event.idVendeur);
      emit(CompteMobileMoneyLoaded(compte));
    } catch (e) {
      emit(PaiementError(
        mapErrorToMessage(
            e, 'Erreur lors du chargement des coordonnées.'),
      ));
    }
  }

  Future<void> _onEnregistrerPreuve(
    EnregistrerPreuve event,
    Emitter<PaiementState> emit,
  ) async {
    emit(PaiementLoading());
    try {
      final paiement = await enregistrerPreuveUseCase(
        idPaiement: event.idPaiement,
        numeroExpediteur: event.numeroExpediteur,
        referenceTransaction: event.referenceTransaction,
        captureUrl: event.captureUrl,
      );
      emit(PreuveSoumise(paiement));
    } catch (e) {
      emit(PaiementError(
        mapErrorToMessage(
            e, 'Erreur lors de l\'envoi de la preuve.'),
      ));
    }
  }

  Future<void> _onGetPaiementsEnAttente(
    GetPaiementsEnAttente event,
    Emitter<PaiementState> emit,
  ) async {
    emit(PaiementLoading());
    try {
      final paiements =
          await getPaiementsEnAttenteUseCase(event.idArtisan);
      emit(PaiementsEnAttenteLoaded(paiements));
    } catch (e) {
      emit(PaiementError(
        mapErrorToMessage(
            e, 'Erreur lors du chargement des paiements.'),
      ));
    }
  }

  Future<void> _onUpdateStatutPaiement(
    UpdateStatutPaiement event,
    Emitter<PaiementState> emit,
  ) async {
    emit(PaiementLoading());
    try {
      final paiement = await updateStatutPaiementUseCase(
        event.idPaiement,
        event.nouveauStatut,
      );
      emit(PaiementStatusUpdated(paiement));
    } catch (e) {
      emit(PaiementError(
        mapErrorToMessage(
            e, 'Erreur lors de la mise à jour du statut.'),
      ));
    }
  }
}
