class ProductImageModel {
  final int id;
  final String url;
  final int ordre;

  ProductImageModel({required this.id, required this.url, required this.ordre});

  factory ProductImageModel.fromJson(Map<String, dynamic> json) {
    return ProductImageModel(
      id: json['id_image'],
      url: json['image_url'],
      ordre: json['ordre'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id_image': id, 'image_url': url, 'ordre': ordre};
  }

  ProductImageModel copyWith({int? id, String? url, int? ordre}) {
    return ProductImageModel(
      id: id ?? this.id,
      url: url ?? this.url,
      ordre: ordre ?? this.ordre,
    );
  }
}
