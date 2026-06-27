class BannerModel {
  final int id;
  final String imageUrl;
  final String title;

  BannerModel({required this.id, required this.imageUrl, required this.title});

  factory BannerModel.fromJson(Map<String, dynamic> json) => BannerModel(
        id: json['id'],
        imageUrl: json['image_url'],
        title: json['title'],
      );
}
