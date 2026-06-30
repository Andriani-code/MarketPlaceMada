import 'package:marketplacemada/features/vendeur/domain/entities/vente_stat_entity.dart';

class VenteStatModel extends VenteStatEntity {
  const VenteStatModel({
    required super.chiffreAffaires,
    required super.nombreCommandes,
    required super.nombreProduits,
    required super.produitsRupture,
    required super.ventesParJour,
  });

  factory VenteStatModel.fromData({
    required double chiffreAffaires,
    required int nombreCommandes,
    required int nombreProduits,
    required int produitsRupture,
    required Map<String, double> ventesParJour,
  }) {
    return VenteStatModel(
      chiffreAffaires: chiffreAffaires,
      nombreCommandes: nombreCommandes,
      nombreProduits: nombreProduits,
      produitsRupture: produitsRupture,
      ventesParJour: ventesParJour,
    );
  }

  VenteStatEntity toEntity() {
    return VenteStatEntity(
      chiffreAffaires: chiffreAffaires,
      nombreCommandes: nombreCommandes,
      nombreProduits: nombreProduits,
      produitsRupture: produitsRupture,
      ventesParJour: ventesParJour,
    );
  }
}
