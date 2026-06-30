import 'package:marketplacemada/features/produits/domain/entities/produit_entity.dart';
import 'package:marketplacemada/features/orders/domain/entities/commande_entity.dart';

abstract class VendeurRepository {
  // Gestion Produits
  Future<List<ProduitEntity>> getVendeurProduits(String idVendeur);
  Future<void> addProduit(ProduitEntity produit);
  Future<void> updateProduit(ProduitEntity produit);
  Future<void> deleteProduit(int idProduit);
  
  // Gestion Commandes
  Future<List<CommandeEntity>> getCommandesRecues(String idVendeur);
  Future<void> updateCommandeStatut(int idCommande, String nouveauStatut);
}
