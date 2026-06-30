class VenteStatEntity {
  final double chiffreAffaires;
  final int nombreCommandes;
  final int nombreProduits;
  final int produitsRupture;
  final Map<String, double> ventesParJour; // E.g. {"Lun": 15000, "Mar": 24000, ...}

  const VenteStatEntity({
    required this.chiffreAffaires,
    required this.nombreCommandes,
    required this.nombreProduits,
    required this.produitsRupture,
    required this.ventesParJour,
  });
}
