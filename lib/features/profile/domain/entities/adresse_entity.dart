import 'package:equatable/equatable.dart';

class AdresseEntity extends Equatable {
  final int idAdresse;
  final String idClient;
  final String libelle;
  final String adresse;
  final String? ville;
  final String? codePostal;
  final String? telephone;
  final bool estPrincipale;

  const AdresseEntity({
    required this.idAdresse,
    required this.idClient,
    required this.libelle,
    required this.adresse,
    this.ville,
    this.codePostal,
    this.telephone,
    required this.estPrincipale,
  });

  @override
  List<Object?> get props => [
        idAdresse,
        idClient,
        libelle,
        adresse,
        ville,
        codePostal,
        telephone,
        estPrincipale,
      ];
}
