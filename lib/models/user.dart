class UserModel {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String? profileImage;
  final List<String> favoritePropertyIds;
  final DateTime createdAt;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.profileImage,
    List<String>? favoritePropertyIds,
    required this.createdAt,
  }) : favoritePropertyIds = favoritePropertyIds ?? [];

  // Convert User to Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'profileImage': profileImage,
      'favoritePropertyIds': favoritePropertyIds,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  // Create User from Map
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'],
      profileImage: map['profileImage'],
      favoritePropertyIds: List<String>.from(map['favoritePropertyIds'] ?? []),
      createdAt: DateTime.parse(map['createdAt']),
    );
  }

  // Create a copy with some fields changed
  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? profileImage,
    List<String>? favoritePropertyIds,
    DateTime? createdAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      profileImage: profileImage ?? this.profileImage,
      favoritePropertyIds: favoritePropertyIds ?? this.favoritePropertyIds,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}