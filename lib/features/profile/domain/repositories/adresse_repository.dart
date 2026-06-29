import 'package:marketplacemada/features/profile/domain/entities/adresse_entity.dart';

abstract class AdresseRepository {
  Future<List<AdresseEntity>> getAdresses(String idClient);
  Future<void> addAdresse(AdresseEntity adresse);
  Future<void> updateAdresse(AdresseEntity adresse);
  Future<void> deleteAdresse(int idAdresse);
  Future<void> setAdressePrincipale(int idAdresse, String idClient);
}
