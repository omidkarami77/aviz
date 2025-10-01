import 'package:aviz/Constants/string_constants.dart';

class Promotion {
  String id;
  String title;
  String description;
  double price;
  String thumbnailUrl;
  Promotion({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.thumbnailUrl,
  });

  factory Promotion.fromJson(Map<String, dynamic> json) {
    return Promotion(
      id: json['id'],
      title: json['name'],
      description: json['description'],
      price: json['price'].toDouble(),
      thumbnailUrl:
          '${StringConstants.baseUrl}files/${json['collectionId']}/${json['id']}/${json['thumbnail']}',
    );
  }
}
