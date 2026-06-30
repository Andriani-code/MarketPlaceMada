import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:marketplacemada/features/orders/data/datasources/commande_remote_datasource.dart';
import 'package:marketplacemada/features/orders/domain/entities/commande_entity.dart';
import 'package:marketplacemada/features/orders/domain/repositories/commande_repository.dart';

class CommandeRepositoryImpl implements CommandeRepository {
  final CommandeRemoteDataSource remoteDataSource;
  final supabase.SupabaseClient supabaseClient;

  CommandeRepositoryImpl(this.remoteDataSource, this.supabaseClient);

  @override
  Future<CommandeEntity> createCommande({
    required String idClient,
    String? idArtisan,
    required double montantTotal,
    required String adresseLivraison,
    required List<Map<String, dynamic>> articles,
    int? idPaiement,
  }) async {
    final data = {
      'id_client': idClient,
      'id_artisan': idArtisan,
      'montant_total': montantTotal,
      'adresse_livraison': adresseLivraison,
      'statut_commande': 'EN_ATTENTE',
      'date_commande': DateTime.now().toIso8601String(),
      if (idPaiement != null) 'id_paiement': idPaiement,
    };

    final commande = await remoteDataSource.createCommande(data);

    // Insert each article into detail_commandes table
    for (final article in articles) {
      final quantite = article['quantite'] as int;
      final prixUnitaire = (article['prix'] as num).toDouble();
      await supabaseClient.from('detail_commandes').insert({
        'id_commande': commande.idCommande,
        'id_produit': article['idProduit'],
        'quantite': quantite,
        'prix_unitaire': prixUnitaire,
        'sous_total': quantite * prixUnitaire,
      });
    }

    // Notify the client
    await supabaseClient.from('notifications').insert({
      'id_client': idClient,
      'type': 'COMMANDE',
      'titre': 'Commande confirmée',
      'message': 'Votre commande #CMD-${commande.idCommande.toString().padLeft(4, '0')} a été créée avec succès.',
      'reference_type': 'commande',
      'reference_id': commande.idCommande,
      'lien_action': '/orders/${commande.idCommande}',
    });

    // Notify the vendor
    if (idArtisan != null) {
      await supabaseClient.from('notifications').insert({
        'id_client': idArtisan,
        'type': 'COMMANDE',
        'titre': 'Nouvelle commande reçue',
        'message': 'Vous avez reçu une nouvelle commande #CMD-${commande.idCommande.toString().padLeft(4, '0')}.',
        'reference_type': 'commande',
        'reference_id': commande.idCommande,
        'lien_action': '/vendeur/commande-detail',
      });
    }

    return commande.toEntity();
  }

  @override
  Future<List<CommandeEntity>> getCommandesClient(String idClient) async {
    final models = await remoteDataSource.getCommandesClient(idClient);
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<CommandeEntity> updateStatutCommande(
    int idCommande,
    String nouveauStatut,
  ) async {
    final model = await remoteDataSource.updateStatutCommande(
      idCommande,
      nouveauStatut,
    );

    if (model.idArtisan != null) {
      final labels = {
        'EN_ATTENTE': 'mise en attente',
        'CONFIRMEE': 'confirmée',
        'EXPEDIEE': 'expédiée',
        'LIVREE': 'livrée',
        'ANNULEE': 'annulée',
      };
      final label = labels[nouveauStatut] ?? nouveauStatut;
      await supabaseClient.from('notifications').insert({
        'id_client': model.idArtisan,
        'type': 'COMMANDE',
        'titre': 'Commande $label',
        'message': 'La commande #CMD-${model.idCommande.toString().padLeft(4, '0')} a été $label par le client.',
        'reference_type': 'commande',
        'reference_id': model.idCommande,
        'lien_action': '/vendeur/commande-detail',
      });
    }

    return model.toEntity();
  }
}
