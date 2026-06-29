import 'package:marketplacemada/features/profile/data/datasources/adresse_remote_datasource.dart';
import 'package:marketplacemada/features/profile/data/models/adresse_model.dart';
import 'package:marketplacemada/features/profile/domain/entities/adresse_entity.dart';
import 'package:marketplacemada/features/profile/domain/repositories/adresse_repository.dart';

class AdresseRepositoryImpl implements AdresseRepository {
  final AdresseRemoteDataSource remoteDataSource;

  AdresseRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<AdresseEntity>> getAdresses(String idClient) async {
    return await remoteDataSource.getAdresses(idClient);
  }

  @override
  Future<void> addAdresse(AdresseEntity adresse) async {
    final model = AdresseModel(
      idAdresse: adresse.idAdresse,
      idClient: adresse.idClient,
      libelle: adresse.libelle,
      adresse: adresse.adresse,
      ville: adresse.ville,
      codePostal: adresse.codePostal,
      telephone: adresse.telephone,
      estPrincipale: adresse.estPrincipale,
    );
    await remoteDataSource.addAdresse(model);
  }

  @override
  Future<void> updateAdresse(AdresseEntity adresse) async {
    final updates = {
      'libelle': adresse.libelle,
      'adresse': adresse.adresse,
      'ville': adresse.ville,
      'codePostal': adresse.codePostal,
      'telephone': adresse.telephone,
    };
    await remoteDataSource.updateAdresse(adresse.idAdresse, updates);
  }

  @override
  Future<void> deleteAdresse(int idAdresse) async {
    await remoteDataSource.deleteAdresse(idAdresse);
  }

  @override
  Future<void> setAdressePrincipale(int idAdresse, String idClient) async {
    await remoteDataSource.setAdressePrincipale(idAdresse, idClient);
  }
}
