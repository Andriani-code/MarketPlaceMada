import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:marketplacemada/features/paiement/data/models/paiement_model.dart';
import 'package:marketplacemada/features/paiement/domain/entities/paiement_entity.dart';

class PaiementRemoteDataSource {
  final supabase.SupabaseClient _client;

  PaiementRemoteDataSource(this._client);

  // ── Paiement ──────────────────────────────────────────

  Future<PaiementModel> createPaiement(Map<String, dynamic> data) async {
    final response = await _client
        .from('paiements')
        .insert(data)
        .select()
        .single();
    return PaiementModel.fromSupabase(response);
  }

  Future<List<PaiementEntityWithCommande>> getPaiementsEnAttente(
    String idArtisan,
  ) async {
    // Use RPC function that joins paiements → commandes → detail_commandes → produits → vendeurs
    final response = await _client.rpc('get_paiements_artisan', params: {
      'p_id_vendeur': idArtisan,
    });

    final List<PaiementEntityWithCommande> result = [];
    for (final json in response) {
      result.add(PaiementEntityWithCommande(
        paiement: PaiementModel.fromSupabase(json).toEntity(),
        idCommande: json['id_commande'] as int,
        idClient: json['id_client'] as String,
      ));
    }
    return result;
  }

  Future<PaiementModel> updateStatutPaiement(
    int idPaiement,
    String nouveauStatut,
  ) async {
    final response = await _client
        .from('paiements')
        .update({'statut_paiement': nouveauStatut})
        .eq('id_paiement', idPaiement)
        .select()
        .single();
    return PaiementModel.fromSupabase(response);
  }

  // ── Preuve (directly in paiements table) ──────────────

  Future<PaiementModel> enregistrerPreuve({
    required int idPaiement,
    required String numeroExpediteur,
    required String referenceTransaction,
    String? captureUrl,
  }) async {
    final response = await _client
        .from('paiements')
        .update({
          'numero_expediteur': numeroExpediteur,
          'reference_paiement': referenceTransaction,
          if (captureUrl != null) 'capture_ecran': captureUrl,
          'statut_paiement': 'A_VERIFIER',
        })
        .eq('id_paiement', idPaiement)
        .select()
        .single();
    return PaiementModel.fromSupabase(response);
  }

  // ── Compte Mobile Money ───────────────────────────────

  Future<Map<String, dynamic>> getCompteMobileMoney(
    String idVendeur,
  ) async {
    final response = await _client
        .from('vendeurs')
        .select('''
          operateur_mobile, numero_mobile, nom_proprietaire_compte
        ''')
        .eq('id', idVendeur)
        .maybeSingle();

    if (response == null) {
      return {
        'operateur': 'MVola',
        'numero': '+261 00 000 00',
        'nom_proprietaire': 'Artisan',
      };
    }

    return {
      'operateur': response['operateur_mobile'] as String? ?? 'MVola',
      'numero': response['numero_mobile'] as String? ?? '+261 00 000 00',
      'nom_proprietaire':
          response['nom_proprietaire_compte'] as String? ?? 'Artisan',
    };
  }
}

// PaiementEntityWithCommande est défini dans paiement_entity.dart (couche domain)
