class LaundryModel {

  final String id;
  final String name;
  final String description;
  final String image;
  final String address;

  final double rating;

  final bool isOpen;

  LaundryModel({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.address,
    required this.rating,
    required this.isOpen,
  });

  factory LaundryModel.fromJson(
      Map<String, dynamic> json) {

    return LaundryModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description:
          json['description'] ?? '',
      image: json['image'] ?? '',
      address: json['address'] ?? '',
      rating:
          (json['rating'] ?? 0)
              .toDouble(),
      isOpen:
          json['isOpen'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {

    return {
      'id': id,
      'name': name,
      'description':
          description,
      'image': image,
      'address': address,
      'rating': rating,
      'isOpen': isOpen,
    };
  }
}