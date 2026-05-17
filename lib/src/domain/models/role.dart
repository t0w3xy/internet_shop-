class Role {
  final String id;
  final String name;
  final String description;

  const Role({
    required this.id,
    required this.name,
    required this.description,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'description': description,
  };

  factory Role.fromMap(Map<String, dynamic> map) {
    return Role(
      id: map['id'] as String,
      name: map['name'] as String,
      description: map['description'] as String,
    );
  }
}