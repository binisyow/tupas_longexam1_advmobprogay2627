import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../models/post.dart';
import '../services/post_service.dart';
import '../widgets/post_card.dart';

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  static const _pageSize = 10;

  final _scrollController = ScrollController();
  final _postService = PostService();
  final List<Post> _posts = [];
  bool _isLoading = false;
  bool _hasMore = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_loadWhenNearEnd);
    _loadNextPage();
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_loadWhenNearEnd)
      ..dispose();
    super.dispose();
  }

  void _loadWhenNearEnd() {
    if (!_scrollController.hasClients) return;
    if (_scrollController.position.extentAfter < 700) {
      _loadNextPage();
    }
  }

  Future<void> _loadNextPage() async {
    if (_isLoading || !_hasMore) return;
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final nextPosts = await _postService.getPosts(
        limit: _pageSize,
        skip: _posts.length,
      );
      if (!mounted) return;
      setState(() {
        _posts.addAll(nextPosts);
        _hasMore = nextPosts.length == _pageSize;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _errorMessage = error.toString().replaceFirst('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: _scrollController,
      itemCount: _posts.length + 1,
      itemBuilder: (context, index) {
        if (index == _posts.length) {
          if (_errorMessage != null) {
            return ListTile(
              title: Text(_errorMessage!),
              trailing: TextButton(
                onPressed: _loadNextPage,
                child: const Text('Retry'),
              ),
            );
          }
          return Padding(
            padding: EdgeInsets.all(16.h),
            child: Center(
              child: _isLoading
                  ? const CircularProgressIndicator()
                  : const Text('You are all caught up.'),
            ),
          );
        }

        final post = _posts[index];
        return PostCard(
          postId: post.id,
          userName: 'User ${post.userId}',
          postContent: '${post.title}\n${post.body}',
          numOfLikes: post.reactions,
          date: 'Post ${post.id}',
          profileImageUrl: 'https://dummyjson.com/icon/user${post.userId}/128',
        );
      },
    );
  }
}
