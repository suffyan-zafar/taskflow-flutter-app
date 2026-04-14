class User {
  final String id;
  final String email;
  final String? userName;
  final String? firstName;
  final String? lastName;
  final String fullName;
  final bool isActive;
  final DateTime createdAt;
  final DateTime? lastLoginAt;
  final List<String> roles;

  User({
    required this.id,
    required this.email,
    this.userName,
    this.firstName,
    this.lastName,
    required this.fullName,
    required this.isActive,
    required this.createdAt,
    this.lastLoginAt,
    required this.roles,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      email: json['email'] ?? '',
      userName: json['userName'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      fullName: json['fullName'] ?? '',
      isActive: json['isActive'] ?? true,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      lastLoginAt: json['lastLoginAt'] != null
          ? DateTime.parse(json['lastLoginAt'])
          : null,
      roles: json['roles'] != null
          ? List<String>.from(json['roles'])
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'userName': userName,
      'firstName': firstName,
      'lastName': lastName,
      'fullName': fullName,
      'isActive': isActive,
      'createdAt': createdAt.toIso8601String(),
      'lastLoginAt': lastLoginAt?.toIso8601String(),
      'roles': roles,
    };
  }

  User copyWith({
    String? id,
    String? email,
    String? userName,
    String? firstName,
    String? lastName,
    String? fullName,
    bool? isActive,
    DateTime? createdAt,
    DateTime? lastLoginAt,
    List<String>? roles,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      userName: userName ?? this.userName,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      fullName: fullName ?? this.fullName,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
      roles: roles ?? this.roles,
    );
  }

  bool get isAdmin => roles.contains('Admin');
}
