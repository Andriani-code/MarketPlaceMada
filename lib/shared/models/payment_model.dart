import '../enums/payment_mode.dart';
import '../enums/payment_status.dart';

class PaymentModel {
  final int id;
  final double montant;
  final PaymentMode mode;
  final PaymentStatus statut;

  PaymentModel({
    required this.id,
    required this.montant,
    required this.mode,
    required this.statut,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      id: json['id_paiement'] ?? json['id'],
      montant: (json['montant'] as num).toDouble(),
      mode: PaymentMode.values.firstWhere(
        (e) =>
            e.name.toLowerCase().replaceAll('_', '') ==
            (json['mode'] as String).toLowerCase().replaceAll('_', ''),
        orElse: () => PaymentMode.mvola,
      ),
      statut: PaymentStatus.values.firstWhere(
        (e) =>
            e.name.toLowerCase().replaceAll('_', '') ==
            (json['statut'] as String).toLowerCase().replaceAll('_', ''),
        orElse: () => PaymentStatus.enAttente,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_paiement': id,
      'montant': montant,
      'mode': mode.name.toUpperCase(),
      'statut': statut.name.toUpperCase(),
    };
  }

  PaymentModel copyWith({
    int? id,
    double? montant,
    PaymentMode? mode,
    PaymentStatus? statut,
  }) {
    return PaymentModel(
      id: id ?? this.id,
      montant: montant ?? this.montant,
      mode: mode ?? this.mode,
      statut: statut ?? this.statut,
    );
  }
}
