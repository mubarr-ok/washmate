class ServiceModel {

  final String serviceId;

  final String name;

  final double pricePerKg;

  final int estimatedHour;

  final bool isAvailable;

  ServiceModel({
    required this.serviceId,
    required this.name,
    required this.pricePerKg,
    required this.estimatedHour,
    required this.isAvailable,
  });

  factory ServiceModel.fromJson(
      Map<String, dynamic> json) {

    return ServiceModel(
      serviceId:
          json['serviceId'] ?? '',

      name:
          json['name'] ?? '',

      pricePerKg:
          (json['pricePerKg'] ?? 0)
              .toDouble(),

      estimatedHour:
          json['estimatedHour'] ?? 0,

      isAvailable:
          json['isAvailable'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {

    return {
      'serviceId': serviceId,
      'name': name,
      'pricePerKg': pricePerKg,
      'estimatedHour': estimatedHour,
      'isAvailable': isAvailable,
    };
  }
}