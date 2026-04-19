import 'user.dart';

class Group {

  Group({
    required this.id,
    required this.name,
    required this.members,
    required this.createdAt,
    this.description,
  });

  factory Group.fromJson(Map<String, dynamic> json) {
    return Group(
      id: json['id'] as String,
      name: json['name'] as String,
      members: (json['members'] as List)
          .map((e) => User.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      description: json['description'] as String?,
    );
  }
  final String id;
  final String name;
  final List<User> members;
  final DateTime createdAt;
  final String? description;

  Map<String, dynamic> toJson() => {
      'id': id,
      'name': name,
      'members': members.map((e) => e.toJson()).toList(),
      'createdAt': createdAt.toIso8601String(),
      'description': description,
    };

  Group copyWith({
    String? id,
    String? name,
    List<User>? members,
    DateTime? createdAt,
    String? description,
  }) => Group(
      id: id ?? this.id,
      name: name ?? this.name,
      members: members ?? this.members,
      createdAt: createdAt ?? this.createdAt,
      description: description ?? this.description,
    );

  @override
  String toString() => 'Group(id: $id, name: $name, members: ${members.length})';
}
