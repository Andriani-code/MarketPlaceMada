class VendeurEnAttente {
  final String id;
  final String nomBoutique;
  final String? description;
  final String statutValidation;
  final String? operateurMobile;
  final String? numeroMobile;
  final String? nomProprietaireCompte;
  final String nom;
  final String prenom;
  final String? telephone;
  final DateTime? dateInscription;

  const VendeurEnAttente({
    required this.id,
    required this.nomBoutique,
    this.description,
    required this.statutValidation,
    this.operateurMobile,
    this.numeroMobile,
    this.nomProprietaireCompte,
    required this.nom,
    required this.prenom,
    this.telephone,
    this.dateInscription,
  });

  String get fullName => '$prenom $nom';
}
