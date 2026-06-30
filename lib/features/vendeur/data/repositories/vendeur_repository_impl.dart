import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:marketplacemada/core/di/injection_container.dart';
import 'package:marketplacemada/core/services/storage_service.dart';
import 'package:marketplacemada/features/produits/domain/entities/produit_entity.dart';
import 'package:marketplacemada/features/orders/domain/entities/commande_entity.dart';
import 'package:marketplacemada/features/vendeur/data/datasources/vendeur_remote_datasource.dart';
import 'package:marketplacemada/features/vendeur/domain/entities/vente_stat_entity.dart';
import 'package:marketplacemada/features/vendeur/domain/entities/livraison_entity.dart';
import 'package:marketplacemada/features/vendeur/data/models/livraison_model.dart';
import 'package:marketplacemada/features/vendeur/domain/repositories/vendeur_repository.dart';

class VendeurRepositoryImpl implements VendeurRepository {
  final VendeurRemoteDataSource remoteDataSource;
  final StorageService storageService;

  VendeurRepositoryImpl(this.remoteDataSource, this.storageService);

  @override
  Future<List<ProduitEntity>> getVendeurProduits(String idVendeur) async {
    return await remoteDataSource.getVendeurProduits(idVendeur);
  }

  @override
  Future<void> addProduit(ProduitEntity produit) async {
    final produitData = {
      'nom': produit.nom,
      'description': produit.description,
      'prix': produit.prix,
      'stock': produit.stock,
      'id_categorie': produit.idCategorie,
      'id_vendeur': produit.idVendeur,
    };
    final response = await remoteDataSource.addProduit(produitData);
    final newId = response['id_produit'] as int;

    if (produit.imageUrl != null) {
      await remoteDataSource.addImageProduit(newId, produit.imageUrl!);
    }
  }

  @override
  Future<void> updateProduit(ProduitEntity produit) async {
    final updates = {
      'nom': produit.nom,
      'description': produit.description,
      'prix': produit.prix,
      'stock': produit.stock,
      'id_categorie': produit.idCategorie,
      'id_vendeur': produit.idVendeur,
    };
    await remoteDataSource.updateProduit(produit.idProduit, updates);

    if (produit.imageUrl != null) {
      final existingImages = await remoteDataSource.getImageProduits(produit.idProduit);
      if (existingImages.isEmpty) {
        await remoteDataSource.addImageProduit(produit.idProduit, produit.imageUrl!);
      } else {
        await remoteDataSource.updateImageProduit(existingImages.first['id_image'] as int, produit.imageUrl!);
      }
    }
  }

  @override
  Future<void> deleteProduit(int idProduit) async {
    final images = await remoteDataSource.getImageProduits(idProduit);
    final urls = images.map((img) => img['image_url'] as String).toList();

    await remoteDataSource.deleteImageProduits(idProduit);
    await remoteDataSource.deleteProduit(idProduit);

    if (urls.isNotEmpty) {
      await storageService.deleteImages('products', urls);
    }
  }

  @override
  Future<List<CommandeEntity>> getCommandesVendeur(String idVendeur) async {
    final models = await remoteDataSource.getCommandesRecues(idVendeur);
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<CommandeEntity> getDetailCommande(int idCommande) async {
    final model = await remoteDataSource.getDetailCommande(idCommande);
    return model.toEntity();
  }

  @override
  Future<void> updateStatutCommande(int idCommande, String nouveauStatut) async {
    final commande = await getDetailCommande(idCommande);
    await remoteDataSource.updateCommandeStatut(idCommande, nouveauStatut);

    final labels = {
      'EN_ATTENTE': 'mise en attente',
      'CONFIRMEE': 'confirmée',
      'EXPEDIEE': 'expédiée',
      'LIVREE': 'livrée',
      'ANNULEE': 'annulée',
    };
    final label = labels[nouveauStatut] ?? nouveauStatut;
    final client = sl<supabase.SupabaseClient>();
    await client.from('notifications').insert({
      'id_client': commande.idClient,
      'type': 'COMMANDE',
      'titre': 'Commande $label',
      'message': 'Votre commande #CMD-${idCommande.toString().padLeft(4, '0')} a été $label.',
      'reference_type': 'commande',
      'reference_id': idCommande,
      'lien_action': '/orders/$idCommande',
    });
  }

  @override
  Future<List<CommandeEntity>> getCommandesRecues(String idVendeur) async {
    return getCommandesVendeur(idVendeur);
  }

  @override
  Future<void> updateCommandeStatut(int idCommande, String nouveauStatut) async {
    await updateStatutCommande(idCommande, nouveauStatut);
  }

  @override
  Future<LivraisonEntity?> getLivraisonCommande(int idCommande) async {
    final data = await remoteDataSource.getLivraisonCommande(idCommande);
    if (data == null) return null;
    return LivraisonModel.fromSupabase(data);
  }

  @override
  Future<void> updateStatutLivraison(int idLivraison, String nouveauStatut) async {
    await remoteDataSource.updateStatutLivraison(idLivraison, nouveauStatut);
  }

  @override
  Future<Map<String, dynamic>?> getClientById(String idClient) async {
    return await remoteDataSource.getClientById(idClient);
  }

  @override
  Future<VenteStatEntity> getVentesStats(String idVendeur) async {
    final client = sl<supabase.SupabaseClient>();

    final produits = await client
        .from('produits')
        .select('id_produit, stock')
        .eq('id_vendeur', idVendeur);

    final commandes = await client
        .from('commandes')
        .select('montant_total, statut_commande, date_commande')
        .eq('id_artisan', idVendeur);

    final nombreProduits = (produits as List).length;
    final produitsRupture = (produits as List).where((p) => (p['stock'] as int) <= 0).length;

    double chiffreAffaires = 0;
    int nombreCommandes = 0;

    final joursSemaine = ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam', 'Dim'];
    final ventesParJour = <String, double>{};
    for (final j in joursSemaine) {
      ventesParJour[j] = 0;
    }

    for (final cmd in (commandes as List)) {
      if (cmd['statut_commande'] == 'LIVREE' || cmd['statut_commande'] == 'CONFIRMEE') {
        chiffreAffaires += (cmd['montant_total'] as num).toDouble();
        nombreCommandes++;
      }
      final dateStr = cmd['date_commande'] as String?;
      if (dateStr != null) {
        final date = DateTime.tryParse(dateStr);
        if (date != null) {
          final dayIndex = date.weekday - 1; // DateTime.monday = 1
          if (dayIndex >= 0 && dayIndex < 7) {
            ventesParJour[joursSemaine[dayIndex]] =
                (ventesParJour[joursSemaine[dayIndex]] ?? 0) + (cmd['montant_total'] as num).toDouble();
          }
        }
      }
    }

    return VenteStatEntity(
      chiffreAffaires: chiffreAffaires,
      nombreCommandes: nombreCommandes,
      nombreProduits: nombreProduits,
      produitsRupture: produitsRupture,
      ventesParJour: ventesParJour,
    );
  }
}
