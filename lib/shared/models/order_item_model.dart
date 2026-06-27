class OrderItemModel {
  final int id;
  final int orderId;
  final int productId;
  final int quantity;
  final double priceUnit;
  final double subtotal;

  OrderItemModel({
    required this.id,
    required this.orderId,
    required this.productId,
    required this.quantity,
    required this.priceUnit,
    required this.subtotal,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      id: json['id_detail'],
      orderId: json['id_commande'],
      productId: json['id_produit'],
      quantity: json['quantite'],
      priceUnit: (json['prix_unitaire'] as num).toDouble(),
      subtotal: (json['sous_total'] as num).toDouble(),
    );
  }
}
