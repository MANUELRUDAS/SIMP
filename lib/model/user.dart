class User {
  final int id;
  final String username;
  final String nombre;
  final String avatar;
  
  User({
    required this.id,
    required this.username,
    required this.nombre,
    required this.avatar,
  });

  static Future<void> fromJson(user) async {}
}