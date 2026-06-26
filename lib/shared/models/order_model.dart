import '../enums/order_status.dart';

class OrderModel {
  final int id;
  final DateTime date;
  final OrderStatus statut;
  final double montantTotal;
  final String idClient;
  final String adresseLivraison;

  OrderModel({
    required this.id,
    required this.date,
    required this.statut,
    required this.montantTotal,
    required this.idClient,
    required this.adresseLivraison,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id_commande'],
      date: DateTime.parse(json['date_commande']),
      statut: OrderStatus.values.firstWhere(
        (e) =>
            e.name.toLowerCase().replaceAll('_', '') ==
            (json['statut_commande'] as String).toLowerCase().replaceAll(
              '_',
              '',
            ),
        orElse: () => OrderStatus.enAttente,
      ),
      montantTotal: (json['montant_total'] as num).toDouble(),
      idClient: json['id_client'],
      adresseLivraison: json['adresse_livraison'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_commande': id,
      'date_commande': date.toIso8601String(),
      'statut_commande': statut.name.toUpperCase(),
      'montant_total': montantTotal,
      'id_client': idClient,
      'adresse_livraison': adresseLivraison,
    };
  }

  OrderModel copyWith({
    int? id,
    DateTime? date,
    OrderStatus? statut,
    double? montantTotal,
    String? idClient,
    String? adresseLivraison,
  }) {
    return OrderModel(
      id: id ?? this.id,
      date: date ?? this.date,
      statut: statut ?? this.statut,
      montantTotal: montantTotal ?? this.montantTotal,
      idClient: idClient ?? this.idClient,
      adresseLivraison: adresseLivraison ?? this.adresseLivraison,
    );
  }
}
