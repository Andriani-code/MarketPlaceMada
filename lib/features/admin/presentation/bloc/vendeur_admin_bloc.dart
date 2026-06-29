import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/features/admin/domain/usecases/get_vendeurs_en_attente_usecase.dart';
import 'package:marketplacemada/features/admin/domain/usecases/update_statut_vendeur_usecase.dart';
import 'package:marketplacemada/features/admin/presentation/bloc/vendeur_admin_event.dart';
import 'package:marketplacemada/features/admin/presentation/bloc/vendeur_admin_state.dart';
import 'package:marketplacemada/features/admin/domain/entities/vendeur_en_attente.dart';

class VendeurAdminBloc extends Bloc<VendeurAdminEvent, VendeurAdminState> {
  final GetVendeursEnAttenteUseCase getVendeursEnAttenteUseCase;
  final UpdateStatutVendeurUseCase updateStatutVendeurUseCase;

  VendeurAdminBloc({
    required this.getVendeursEnAttenteUseCase,
    required this.updateStatutVendeurUseCase,
  }) : super(const VendeurAdminInitial()) {
    on<LoadVendeursEnAttente>(_onLoad);
    on<ValiderVendeur>(_onValider);
    on<RejeterVendeur>(_onRejeter);
  }

  Future<void> _onLoad(
    LoadVendeursEnAttente event,
    Emitter<VendeurAdminState> emit,
  ) async {
    emit(const VendeurAdminLoading());
    try {
      final rows = await getVendeursEnAttenteUseCase();
      final vendeurs = rows.map((r) => VendeurEnAttente(
        id: r['id'] as String,
        nomBoutique: r['nom_boutique'] as String? ?? '',
        description: r['description'] as String?,
        statutValidation: r['statut_validation'] as String? ?? 'EN_ATTENTE',
        operateurMobile: r['operateur_mobile'] as String?,
        numeroMobile: r['numero_mobile'] as String?,
        nomProprietaireCompte: r['nom_proprietaire_compte'] as String?,
        nom: r['nom'] as String? ?? '',
        prenom: r['prenom'] as String? ?? '',
        telephone: r['telephone'] as String?,
        dateInscription: r['date_inscription'] != null
            ? DateTime.tryParse(r['date_inscription'] as String)
            : null,
      )).toList();
      emit(VendeursLoaded(vendeurs));
    } catch (e) {
      emit(VendeurAdminError('Erreur lors du chargement : $e'));
    }
  }

  Future<void> _onValider(
    ValiderVendeur event,
    Emitter<VendeurAdminState> emit,
  ) async {
    try {
      await updateStatutVendeurUseCase(event.idVendeur, 'VALIDE');
      emit(const VendeurAdminActionSuccess('Vendeur validé avec succès'));
      add(const LoadVendeursEnAttente());
    } catch (e) {
      emit(VendeurAdminError('Erreur lors de la validation : $e'));
    }
  }

  Future<void> _onRejeter(
    RejeterVendeur event,
    Emitter<VendeurAdminState> emit,
  ) async {
    try {
      await updateStatutVendeurUseCase(event.idVendeur, 'REJETE');
      emit(const VendeurAdminActionSuccess('Vendeur rejeté'));
      add(const LoadVendeursEnAttente());
    } catch (e) {
      emit(VendeurAdminError('Erreur lors du rejet : $e'));
    }
  }
}
