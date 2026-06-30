import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/get_mes_produits_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/create_produit_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/update_produit_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/delete_produit_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/update_stock_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/get_commandes_vendeur_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/get_detail_commande_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/get_livraison_commande_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/update_statut_livraison_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/update_statut_commande_vendeur_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/get_ventes_stats_usecase.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_event.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_state.dart';
import 'package:marketplacemada/shared/utils/network_error_helper.dart';

class VendeurBloc extends Bloc<VendeurEvent, VendeurState> {
  final GetMesProduitsUseCase getMesProduitsUseCase;
  final CreateProduitUseCase createProduitUseCase;
  final UpdateProduitUseCase updateProduitUseCase;
  final DeleteProduitUseCase deleteProduitUseCase;
  final UpdateStockUseCase updateStockUseCase;
  final GetCommandesVendeurUseCase getCommandesVendeurUseCase;
  final GetDetailCommandeUseCase getDetailCommandeUseCase;
  final UpdateStatutCommandeVendeurUseCase updateStatutCommandeVendeurUseCase;
  final GetLivraisonCommandeUseCase getLivraisonCommandeUseCase;
  final UpdateStatutLivraisonUseCase updateStatutLivraisonUseCase;
  final GetVentesStatsUseCase getVentesStatsUseCase;

  VendeurBloc({
    required this.getMesProduitsUseCase,
    required this.createProduitUseCase,
    required this.updateProduitUseCase,
    required this.deleteProduitUseCase,
    required this.updateStockUseCase,
    required this.getCommandesVendeurUseCase,
    required this.getDetailCommandeUseCase,
    required this.updateStatutCommandeVendeurUseCase,
    required this.getLivraisonCommandeUseCase,
    required this.updateStatutLivraisonUseCase,
    required this.getVentesStatsUseCase,
  }) : super(VendeurInitial()) {
    on<GetVendeurDashboard>(_onGetDashboard);
    on<LoadMesProduits>(_onLoadMesProduits);
    on<CreateProduit>(_onCreateProduit);
    on<UpdateProduit>(_onUpdateProduit);
    on<DeleteProduit>(_onDeleteProduit);
    on<GetCommandesVendeur>(_onGetCommandes);
    on<UpdateStatutCommande>(_onUpdateStatutCommande);
    on<UpdateStock>(_onUpdateStock);
    on<GetDetailCommande>(_onGetDetailCommande);
    on<UpdateStatutLivraisonEvent>(_onUpdateStatutLivraison);
  }

  Future<void> _onGetDashboard(GetVendeurDashboard event, Emitter<VendeurState> emit) async {
    emit(VendeurLoading());
    try {
      final stats = await getVentesStatsUseCase(event.idVendeur);
      final commandes = await getCommandesVendeurUseCase(event.idVendeur);
      emit(VendeurDashboardLoaded(stats: stats, commandes: commandes));
    } catch (e) {
      emit(VendeurError(mapErrorToMessage(e, "Erreur lors du chargement du tableau de bord.")));
    }
  }

  Future<void> _onLoadMesProduits(LoadMesProduits event, Emitter<VendeurState> emit) async {
    emit(VendeurLoading());
    try {
      final produits = await getMesProduitsUseCase(event.idVendeur);
      emit(MesProduitsLoaded(produits: produits));
    } catch (e) {
      emit(VendeurError(mapErrorToMessage(e, "Erreur lors du chargement des produits.")));
    }
  }

  Future<void> _onCreateProduit(CreateProduit event, Emitter<VendeurState> emit) async {
    emit(VendeurLoading());
    try {
      await createProduitUseCase(event.produit);
      emit(VendeurActionSuccess());
    } catch (e) {
      emit(VendeurError(mapErrorToMessage(e, "Erreur lors de la création du produit.")));
    }
  }

  Future<void> _onUpdateProduit(UpdateProduit event, Emitter<VendeurState> emit) async {
    emit(VendeurLoading());
    try {
      await updateProduitUseCase(event.produit);
      emit(VendeurActionSuccess());
    } catch (e) {
      emit(VendeurError(mapErrorToMessage(e, "Erreur lors de la modification du produit.")));
    }
  }

  Future<void> _onDeleteProduit(DeleteProduit event, Emitter<VendeurState> emit) async {
    emit(VendeurLoading());
    try {
      await deleteProduitUseCase(event.idProduit);
      emit(VendeurActionSuccess());
    } catch (e) {
      emit(VendeurError(mapErrorToMessage(e, "Erreur lors de la suppression du produit.")));
    }
  }

  Future<void> _onGetCommandes(GetCommandesVendeur event, Emitter<VendeurState> emit) async {
    emit(VendeurLoading());
    try {
      final commandes = await getCommandesVendeurUseCase(event.idVendeur);
      emit(CommandesLoaded(commandes: commandes));
    } catch (e) {
      emit(VendeurError(mapErrorToMessage(e, "Erreur lors du chargement des commandes.")));
    }
  }

  Future<void> _onUpdateStatutCommande(UpdateStatutCommande event, Emitter<VendeurState> emit) async {
    emit(VendeurLoading());
    try {
      await updateStatutCommandeVendeurUseCase(event.idCommande, event.nouveauStatut);
      emit(VendeurActionSuccess());
    } catch (e) {
      emit(VendeurError(mapErrorToMessage(e, "Erreur lors de la mise à jour du statut.")));
    }
  }

  Future<void> _onUpdateStock(UpdateStock event, Emitter<VendeurState> emit) async {
    try {
      await updateStockUseCase(event.idProduit, event.nouveauStock);
      emit(VendeurActionSuccess());
    } catch (e) {
      emit(VendeurError(mapErrorToMessage(e, "Erreur lors de la mise à jour du stock.")));
    }
  }

  Future<void> _onGetDetailCommande(GetDetailCommande event, Emitter<VendeurState> emit) async {
    emit(VendeurLoading());
    try {
      final commande = await getDetailCommandeUseCase(event.idCommande);
      final livraison = await getLivraisonCommandeUseCase(event.idCommande);
      emit(DetailCommandeLoaded(commande: commande, livraison: livraison));
    } catch (e) {
      emit(VendeurError(mapErrorToMessage(e, "Erreur lors du chargement du détail.")));
    }
  }

  Future<void> _onUpdateStatutLivraison(UpdateStatutLivraisonEvent event, Emitter<VendeurState> emit) async {
    try {
      await updateStatutLivraisonUseCase(event.idLivraison, event.nouveauStatut);
      emit(VendeurActionSuccess());
    } catch (e) {
      emit(VendeurError(mapErrorToMessage(e, "Erreur lors de la mise à jour de la livraison.")));
    }
  }
}
