class UserModel {

  final String uid;
  final String name;
  final String email;
  final String phone;
  final String photoUrl;
  final String address;
  final String role;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.phone,
    required this.photoUrl,
    required this.address,
    required this.role,
  });

  factory UserModel.fromJson(
    Map<String,dynamic> json,
  ) {

    return UserModel(
      uid: json['uid'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      photoUrl: json['photoUrl'] ?? '',
      address: json['address'] ?? '',
      role: json['role'] ?? 'customer',
    );
  }

  Map<String,dynamic> toJson() {

    return {
      'uid': uid,
      'name': name,
      'email': email,
      'phone': phone,
      'photoUrl': photoUrl,
      'address': address,
      'role': role,
    };
  }
}