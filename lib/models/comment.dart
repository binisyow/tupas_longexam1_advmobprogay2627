class Comment {
  const Comment({
    required this.id,
    required this.body,
    required this.username,
    required this.userId,
  });

  final int id;
  final String body;
  final String username;
  final int userId;

  factory Comment.fromJson(Map<String, dynamic> json) {
    final user = json['user'] as Map<String, dynamic>? ?? {};
    return Comment(
      id: json['id'] as int? ?? 0,
      body: json['body'] as String? ?? '',
      username: user['username'] as String? ?? 'User',
      userId: user['id'] as int? ?? 0,
    );
  }
}
