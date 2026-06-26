import '../enums/delivery_mode.dart';
import '../enums/delivery_status.dart';

class DeliveryModel {
  final int id;
  final DeliveryMode mode;
  final DeliveryStatus statut;
  final String? numeroSuivi;

  DeliveryModel({
    required this.id,
    required this.mode,
    required this.statut,
    this.numeroSuivi,
  });

  factory DeliveryModel.fromJson(Map<String, dynamic> json) {
    return DeliveryModel(
      id: json['id_livraison'] ?? json['id'],
      mode: DeliveryMode.values.firstWhere(
        (e) =>
            e.name.toLowerCase().replaceAll('_', '') ==
            (json['mode'] as String).toLowerCase().replaceAll('_', ''),
        orElse: () => DeliveryMode.aDomicile,
      ),
      statut: DeliveryStatus.values.firstWhere(
        (e) =>
            e.name.toLowerCase().replaceAll('_', '') ==
            (json['statut'] as String).toLowerCase().replaceAll('_', ''),
        orElse: () => DeliveryStatus.enAttente,
      ),
      numeroSuivi: json['numero_suivi'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_livraison': id,
      'mode': mode.name.toUpperCase(),
      'statut': statut.name.toUpperCase(),
      'numero_suivi': numeroSuivi,
    };
  }

  DeliveryModel copyWith({
    int? id,
    DeliveryMode? mode,
    DeliveryStatus? statut,
    String? numeroSuivi,
  }) {
    return DeliveryModel(
      id: id ?? this.id,
      mode: mode ?? this.mode,
      statut: statut ?? this.statut,
      numeroSuivi: numeroSuivi ?? this.numeroSuivi,
    );
  }
}
