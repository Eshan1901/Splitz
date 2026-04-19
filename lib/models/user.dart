class User { // Color code or initials
  
  User({
    required this.id,
    required this.name,
    this.avatar,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      name: json['name'] as String,
      avatar: json['avatar'] as String?,
    );
  }
  final String id;
  final String name;
  final String? avatar;

  Map<String, dynamic> toJson() => {
      'id': id,
      'name': name,
      'avatar': avatar,
    };

  User copyWith({
    String? id,
    String? name,
    String? avatar,
  }) => User(
      id: id ?? this.id,
      name: name ?? this.name,
      avatar: avatar ?? this.avatar,
    );

  @override
  String toString() => 'User(id: $id, name: $name)';
}
