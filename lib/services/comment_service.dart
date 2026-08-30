import '../models/comment.dart';
import 'post_service.dart';

/// Comment service facade kept separate from post operations.
class CommentService {
  final PostService _postService = PostService();

  Future<List<Comment>> getComments(int postId) {
    return _postService.getComments(postId);
  }
}
