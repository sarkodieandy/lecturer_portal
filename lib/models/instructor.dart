class Instructor {
  final String id;
  final String email;
  final String name;
  final String rank;
  final String unit;
  final String role;
  final String? profileImage;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Instructor({
    required this.id,
    required this.email,
    required this.name,
    required this.rank,
    required this.unit,
    required this.role,
    this.profileImage,
    required this.createdAt,
    this.updatedAt,
  });

  factory Instructor.fromJson(Map<String, dynamic> json) {
    return Instructor(
      id: json['id'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
      rank: json['rank'] as String,
      unit: json['unit'] as String,
      role: json['role'] as String,
      profileImage: json['profile_image'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'rank': rank,
      'unit': unit,
      'role': role,
      'profile_image': profileImage,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  Instructor copyWith({
    String? id,
    String? email,
    String? name,
    String? rank,
    String? unit,
    String? role,
    String? profileImage,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Instructor(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      rank: rank ?? this.rank,
      unit: unit ?? this.unit,
      role: role ?? this.role,
      profileImage: profileImage ?? this.profileImage,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
