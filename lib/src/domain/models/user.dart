class User {
  final String id;
  final String email;
  final String username;
  final String roleId;

  const User({
    required this.id,
    required this.email,
    required this.username,
    required this.roleId,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'email': email,
    'username': username,
    'roleId': roleId,
  };

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] as String,
      email: map['email'] as String,
      username: map['username'] as String,
      roleId: map['roleId'] as String,
    );
  }
}