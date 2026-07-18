/// User model for StayAI
class UserModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String role;
  final String? profileImage;
  final String? bio;
  final String? city;
  final String? state;
  final bool isVerified;
  final bool isActive;
  final String? fcmToken;
  final Map<String, dynamic>? preferences;
  final DateTime createdAt;
  final DateTime updatedAt;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    this.profileImage,
    this.bio,
    this.city,
    this.state,
    this.isVerified = false,
    this.isActive = true,
    this.fcmToken,
    this.preferences,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      role: json['role'] ?? 'tenant',
      profileImage: json['profileImage'],
      bio: json['bio'],
      city: json['city'],
      state: json['state'],
      isVerified: json['isVerified'] ?? false,
      isActive: json['isActive'] ?? true,
      fcmToken: json['fcmToken'],
      preferences: json['preferences'],
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'role': role,
      'profileImage': profileImage,
      'bio': bio,
      'city': city,
      'state': state,
      'isVerified': isVerified,
      'isActive': isActive,
      'fcmToken': fcmToken,
      'preferences': preferences,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? role,
    String? profileImage,
    String? bio,
    String? city,
    String? state,
    bool? isVerified,
    bool? isActive,
    String? fcmToken,
    Map<String, dynamic>? preferences,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      profileImage: profileImage ?? this.profileImage,
      bio: bio ?? this.bio,
      city: city ?? this.city,
      state: state ?? this.state,
      isVerified: isVerified ?? this.isVerified,
      isActive: isActive ?? this.isActive,
      fcmToken: fcmToken ?? this.fcmToken,
      preferences: preferences ?? this.preferences,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  bool get isOwner => role == 'owner';
  bool get isTenant => role == 'tenant';
  bool get isPgManager => role == 'pg_manager';
  bool get isAdmin => role == 'admin';

  @override
  String toString() => 'UserModel(id: $id, name: $name, role: $role)';
}
