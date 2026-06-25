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
            (e) => e.name == json['statut_commande'].toLowerCase(),
        orElse: () => OrderStatus.enAttente,
      ),
      montantTotal: (json['montant_total'] as num).toDouble(),
      idClient: json['id_client'],
      adresseLivraison: json['adresse_livraison'],
    );
  }
}