import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/get_mes_produits_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/create_produit_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/update_produit_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/delete_produit_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/update_stock_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/get_commandes_vendeur_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/get_detail_commande_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/update_statut_commande_vendeur_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/get_livraison_commande_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/update_statut_livraison_usecase.dart';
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
    on<GetVendeurDashboard>(_onGetVendeurDashboard);
    on<GetMesProduitsEvent>(_onGetMesProduits);
    on<CreateProduitEvent>(_onCreateProduit);
    on<UpdateProduitEvent>(_onUpdateProduit);
    on<DeleteProduitEvent>(_onDeleteProduit);
    on<UpdateStockEvent>(_onUpdateStock);
    on<GetCommandesVendeurEvent>(_onGetCommandesVendeur);
    on<GetDetailCommandeEvent>(_onGetDetailCommande);
    on<UpdateStatutCommandeEvent>(_onUpdateStatutCommande);
    on<GetLivraisonCommandeEvent>(_onGetLivraisonCommande);
    on<UpdateStatutLivraisonEvent>(_onUpdateStatutLivraison);
  }

  Future<void> _onGetVendeurDashboard(
    GetVendeurDashboard event,
    Emitter<VendeurState> emit,
  ) async {
    emit(VendeurLoading());
    try {
      final stats = await getVentesStatsUseCase(event.idVendeur);
      final produits = await getMesProduitsUseCase(event.idVendeur);
      final commandes = await getCommandesVendeurUseCase(event.idVendeur);

      emit(VendeurDashboardLoaded(
        stats: stats,
        produits: produits,
        commandes: commandes,
      ));
    } catch (e) {
      emit(VendeurError(mapErrorToMessage(e, 'Impossible de charger le tableau de bord.')));
    }
  }

  Future<void> _onGetMesProduits(
    GetMesProduitsEvent event,
    Emitter<VendeurState> emit,
  ) async {
    emit(VendeurLoading());
    try {
      final produits = await getMesProduitsUseCase(event.idVendeur);
      emit(MesProduitsLoaded(produits));
    } catch (e) {
      emit(VendeurError(mapErrorToMessage(e, 'Impossible de charger vos produits.')));
    }
  }

  Future<void> _onCreateProduit(
    CreateProduitEvent event,
    Emitter<VendeurState> emit,
  ) async {
    emit(VendeurLoading());
    try {
      await createProduitUseCase(event.productData, event.imageUrls);
      emit(const VendeurActionSuccess('Produit ajouté avec succès !'));
      add(GetVendeurDashboard(event.idVendeur));
    } catch (e) {
      emit(VendeurError(mapErrorToMessage(e, "Erreur lors de l'ajout du produit.")));
    }
  }

  Future<void> _onUpdateProduit(
    UpdateProduitEvent event,
    Emitter<VendeurState> emit,
  ) async {
    emit(VendeurLoading());
    try {
      await updateProduitUseCase(event.idProduit, event.productData, event.imageUrls);
      emit(const VendeurActionSuccess('Produit modifié avec succès !'));
      add(GetVendeurDashboard(event.idVendeur));
    } catch (e) {
      emit(VendeurError(mapErrorToMessage(e, 'Erreur lors de la modification du produit.')));
    }
  }

  Future<void> _onDeleteProduit(
    DeleteProduitEvent event,
    Emitter<VendeurState> emit,
  ) async {
    emit(VendeurLoading());
    try {
      await deleteProduitUseCase(event.idProduit);
      emit(const VendeurActionSuccess('Produit supprimé avec succès.'));
      add(GetVendeurDashboard(event.idVendeur));
    } catch (e) {
      emit(VendeurError(mapErrorToMessage(e, 'Erreur lors de la suppression du produit.')));
    }
  }

  Future<void> _onUpdateStock(
    UpdateStockEvent event,
    Emitter<VendeurState> emit,
  ) async {
    try {
      await updateStockUseCase(event.idProduit, event.stock);
      emit(const VendeurActionSuccess('Stock mis à jour avec succès.'));
      add(GetVendeurDashboard(event.idVendeur));
    } catch (e) {
      emit(VendeurError(mapErrorToMessage(e, 'Erreur lors de la mise à jour du stock.')));
    }
  }

  Future<void> _onGetCommandesVendeur(
    GetCommandesVendeurEvent event,
    Emitter<VendeurState> emit,
  ) async {
    emit(VendeurLoading());
    try {
      final commandes = await getCommandesVendeurUseCase(event.idVendeur);
      // Pour éviter de bloquer, on émet un état spécifique ou on recharge via le dashboard.
      // Dans notre app, on peut utiliser le dashboard ou cet événement pour filtrer.
    } catch (e) {
      emit(VendeurError(mapErrorToMessage(e, 'Erreur lors de la récupération des commandes.')));
    }
  }

  Future<void> _onGetDetailCommande(
    GetDetailCommandeEvent event,
    Emitter<VendeurState> emit,
  ) async {
    emit(VendeurLoading());
    try {
      final items = await getDetailCommandeUseCase(event.idCommande);
      final livraison = await getLivraisonCommandeUseCase(event.idCommande);
      emit(DetailCommandeLoaded(items: items, livraison: livraison));
    } catch (e) {
      emit(VendeurError(mapErrorToMessage(e, 'Impossible de charger le détail de la commande.')));
    }
  }

  Future<void> _onUpdateStatutCommande(
    UpdateStatutCommandeEvent event,
    Emitter<VendeurState> emit,
  ) async {
    emit(VendeurLoading());
    try {
      await updateStatutCommandeVendeurUseCase(event.idCommande, event.statut);
      emit(const VendeurActionSuccess('Statut de la commande mis à jour.'));
      add(GetVendeurDashboard(event.idVendeur));
    } catch (e) {
      emit(VendeurError(mapErrorToMessage(e, 'Erreur de mise à jour de la commande.')));
    }
  }

  Future<void> _onGetLivraisonCommande(
    GetLivraisonCommandeEvent event,
    Emitter<VendeurState> emit,
  ) async {
    emit(VendeurLoading());
    try {
      final livraison = await getLivraisonCommandeUseCase(event.idCommande);
      if (livraison != null) {
        emit(LivraisonLoaded(livraison));
      } else {
        emit(const VendeurError('Aucune livraison trouvée pour cette commande.'));
      }
    } catch (e) {
      emit(VendeurError(mapErrorToMessage(e, 'Erreur lors de la récupération de la livraison.')));
    }
  }

  Future<void> _onUpdateStatutLivraison(
    UpdateStatutLivraisonEvent event,
    Emitter<VendeurState> emit,
  ) async {
    emit(VendeurLoading());
    try {
      final livraison = await updateStatutLivraisonUseCase(
        idCommande: event.idCommande,
        statutLivraison: event.statutLivraison,
        numeroSuivi: event.numeroSuivi,
        modeLivraison: event.modeLivraison,
        adresseLivraison: event.adresseLivraison,
      );
      emit(const VendeurActionSuccess('Statut de la livraison mis à jour.'));
      add(GetVendeurDashboard(event.idVendeur));
    } catch (e) {
      emit(VendeurError(mapErrorToMessage(e, 'Erreur lors de la mise à jour de la livraison.')));
    }
  }
}
