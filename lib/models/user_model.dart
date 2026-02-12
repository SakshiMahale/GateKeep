class UserModel {
  final String id;
  final String name;
  final String phoneNumber;
  final String role;
  final String? flatNumber;
  final String? wing;
  final bool isActive;

  UserModel({
    required this.id,
    required this.name,
    required this.phoneNumber,
    required this.role,
    this.flatNumber,
    this.wing,
    required this.isActive,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      name: map['name'],
      phoneNumber: map['phoneNumber'],
      role: map['role'],
      flatNumber: map['flatNumber'],
      wing: map['wing'],
      isActive: map['isActive'] ?? true,
    );
  }
}
