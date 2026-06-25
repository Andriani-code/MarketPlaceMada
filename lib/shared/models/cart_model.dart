class CartModel {
  final int id;
  final String idClient;
  final int idProduit;
  final int quantite;

  CartModel({
    required this.id,
    required this.idClient,
    required this.idProduit,
    required this.quantite,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      id: json['id_panier'] ?? json['id'],
      idClient: json['id_client'],
      idProduit: json['id_produit'],
      quantite: json['quantite'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_panier': id,
      'id_client': idClient,
      'id_produit': idProduit,
      'quantite': quantite,
    };
  }

  CartModel copyWith({
    int? id,
    String? idClient,
    int? idProduit,
    int? quantite,
  }) {
    return CartModel(
      id: id ?? this.id,
      idClient: idClient ?? this.idClient,
      idProduit: idProduit ?? this.idProduit,
      quantite: quantite ?? this.quantite,
    );
  }
}
