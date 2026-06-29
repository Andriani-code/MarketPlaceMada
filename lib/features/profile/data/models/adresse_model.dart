import 'package:equatable/equatable.dart';
import 'package:marketplacemada/features/profile/domain/entities/adresse_entity.dart';

class AdresseModel extends AdresseEntity {
  const AdresseModel({
    required super.idAdresse,
    required super.idClient,
    required super.libelle,
    required super.adresse,
    super.ville,
    super.codePostal,
    super.telephone,
    required super.estPrincipale,
  });

  factory AdresseModel.fromSupabase(Map<String, dynamic> json) {
    return AdresseModel(
      idAdresse: json['id_adresse'] as int,
      idClient: json['id_client'] as String,
      libelle: json['libelle'] as String? ?? 'Adresse principale',
      adresse: json['adresse'] as String,
      ville: json['ville'] as String?,
      codePostal: json['code_postal'] as String?,
      telephone: json['telephone'] as String?,
      estPrincipale: json['est_principale'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toSupabase() {
    return {
      'id_client': idClient,
      'libelle': libelle,
      'adresse': adresse,
      'ville': ville,
      'code_postal': codePostal,
      'telephone': telephone,
      'est_principale': estPrincipale,
    };
  }
}
