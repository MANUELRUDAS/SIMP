class Tweet {
  final int id;
  final int userId;
  String contenido;
  final List<int> likes;

  Tweet({
    required this.id,
    required this.userId,
    required this.contenido,
    required this.likes,
  });
}