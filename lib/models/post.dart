class Post {
  const Post({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
    required this.tags,
    required this.reactions,
    required this.views,
  });

  final int id;
  final int userId;
  final String title;
  final String body;
  final List<String> tags;
  final int reactions;
  final int views;

  factory Post.fromJson(Map<String, dynamic> json) {
    final reactions = json['reactions'];
    final likes = reactions is Map<String, dynamic>
        ? reactions['likes'] as int? ?? 0
        : reactions is int
        ? reactions
        : 0;

    return Post(
      id: json['id'] as int? ?? 0,
      userId: json['userId'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      body: json['body'] as String? ?? '',
      tags: (json['tags'] as List<dynamic>? ?? []).cast<String>(),
      reactions: likes,
      views: json['views'] as int? ?? 0,
    );
  }
}
