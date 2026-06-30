import 'package:marketplacemada/features/produits/domain/entities/produit_entity.dart';
import 'package:marketplacemada/features/orders/domain/entities/commande_entity.dart';
import 'package:marketplacemada/features/vendeur/domain/entities/vente_stat_entity.dart';
import 'package:marketplacemada/features/vendeur/domain/entities/livraison_entity.dart';

abstract class VendeurRepository {
  // Gestion Produits
  Future<List<ProduitEntity>> getVendeurProduits(String idVendeur);
  Future<void> addProduit(ProduitEntity produit);
  Future<void> updateProduit(ProduitEntity produit);
  Future<void> deleteProduit(int idProduit);

  // Gestion Commandes
  Future<List<CommandeEntity>> getCommandesRecues(String idVendeur);
  Future<void> updateCommandeStatut(int idCommande, String nouveauStatut);
  Future<List<CommandeEntity>> getCommandesVendeur(String idVendeur);
  Future<CommandeEntity> getDetailCommande(int idCommande);
  Future<void> updateStatutCommande(int idCommande, String nouveauStatut);

  // Livraison
  Future<LivraisonEntity?> getLivraisonCommande(int idCommande);
  Future<void> updateStatutLivraison(int idLivraison, String nouveauStatut);
  Future<Map<String, dynamic>?> getClientById(String idClient);

  // Stats
  Future<VenteStatEntity> getVentesStats(String idVendeur);
}
