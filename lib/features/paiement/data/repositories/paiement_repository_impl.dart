import 'package:marketplacemada/features/paiement/data/datasources/paiement_remote_datasource.dart';
import 'package:marketplacemada/features/paiement/domain/entities/paiement_entity.dart';
import 'package:marketplacemada/features/paiement/domain/repositories/paiement_repository.dart';

class PaiementRepositoryImpl implements PaiementRepository {
  final PaiementRemoteDataSource remoteDataSource;

  PaiementRepositoryImpl(this.remoteDataSource);

  @override
  Future<PaiementEntity> createPaiement({
    required double montant,
    required String modePaiement,
  }) async {
    final model = await remoteDataSource.createPaiement({
      'montant': montant,
      'mode_paiement': modePaiement,
      'statut_paiement': 'EN_ATTENTE',
      'date_paiement': DateTime.now().toIso8601String(),
    });
    return model.toEntity();
  }

  @override
  Future<PaiementEntity> enregistrerPreuve({
    required int idPaiement,
    required String numeroExpediteur,
    required String referenceTransaction,
    String? captureUrl,
  }) async {
    final model = await remoteDataSource.enregistrerPreuve(
      idPaiement: idPaiement,
      numeroExpediteur: numeroExpediteur,
      referenceTransaction: referenceTransaction,
      captureUrl: captureUrl,
    );
    return model.toEntity();
  }

  @override
  Future<List<PaiementEntityWithCommande>> getPaiementsEnAttente(
    String idArtisan,
  ) async {
    return remoteDataSource.getPaiementsEnAttente(idArtisan);
  }

  @override
  Future<PaiementEntity> updateStatutPaiement(
    int idPaiement,
    StatutPaiement nouveauStatut,
  ) async {
    final model = await remoteDataSource.updateStatutPaiement(
      idPaiement,
      nouveauStatut.value,
    );
    return model.toEntity();
  }

  @override
  Future<CompteMobileMoneyEntity> getCompteMobileMoney(
    String idVendeur,
  ) async {
    final data = await remoteDataSource.getCompteMobileMoney(idVendeur);
    return CompteMobileMoneyEntity(
      operateur: data['operateur'] as String,
      numero: data['numero'] as String,
      nomProprietaire: data['nom_proprietaire'] as String,
    );
  }
}
