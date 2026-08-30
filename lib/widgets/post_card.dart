import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_inkwell_button.dart';
import '../screens/detail_screen.dart';

import '../constants.dart';
import 'custom_font.dart';

import 'package:flutter/material.dart';
import '../models/comment.dart';
import '../services/post_service.dart';

// ignore: must_be_immutable
class PostCard extends StatefulWidget {
  final int postId;
  final String userName;
  final String postContent;
  final String date;
  int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;
  final String adsMarket;

  PostCard({
    super.key,
    this.postId = 0,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    required this.date,
    this.imageUrl = '',
    this.profileImageUrl = '',
    this.adsMarket = '',
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool _isLiked = false;
  bool _isNetworkImage(String url) {
    return url.startsWith('http://') || url.startsWith('https://');
  }

  Widget _buildAvatar() {
    if (widget.profileImageUrl.isEmpty) {
      return const Icon(Icons.person);
    }

    if (_isNetworkImage(widget.profileImageUrl)) {
      return ClipOval(
        child: CachedNetworkImage(
          fit: BoxFit.cover,
          width: 30,
          height: 30,
          imageUrl: widget.profileImageUrl,
          progressIndicatorBuilder: (context, url, downloadProgress) =>
              CircularProgressIndicator(
                color: FB_DARK_PRIMARY,
                value: downloadProgress.progress,
              ),
          errorWidget: (context, url, error) => Icon(Icons.error, size: 100.sp),
        ),
      );
    }

    return ClipOval(
      child: Image.asset(
        widget.profileImageUrl,
        width: 30,
        height: 30,
        fit: BoxFit.cover,
      ),
    );
  }

  Widget _buildPostImage() {
    if (widget.imageUrl.isEmpty) {
      return SizedBox(height: ScreenUtil().setHeight(0.1));
    }

    final double? fixedHeight = widget.adsMarket.isNotEmpty ? 150.h : null;

    if (_isNetworkImage(widget.imageUrl)) {
      return Align(
        alignment: Alignment.center,
        child: CachedNetworkImage(
          imageUrl: widget.imageUrl,
          width: double.infinity,
          height: fixedHeight,
          fit: BoxFit.cover,
          progressIndicatorBuilder: (context, url, downloadProgress) =>
              CircularProgressIndicator(
                color: FB_DARK_PRIMARY,
                value: downloadProgress.progress,
              ),
          errorWidget: (context, url, error) => SizedBox(
            height: fixedHeight ?? 100.sp,
            child: Icon(Icons.error, size: 100.sp),
          ),
        ),
      );
    }

    return Align(
      alignment: Alignment.center,
      child: Image.asset(
        widget.imageUrl,
        width: double.infinity,
        height: fixedHeight,
        fit: BoxFit.cover,
      ),
    );
  }

  void _showComments() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => SafeArea(
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height * .65,
          child: FutureBuilder<List<Comment>>(
            future: PostService().getComments(widget.postId),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(
                  child: Text('Could not load comments: ${snapshot.error}'),
                );
              }
              final comments = snapshot.data ?? const <Comment>[];
              return ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  const Text(
                    'Comments',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  if (comments.isEmpty) const Text('No comments yet.'),
                  ...comments.map(
                    (comment) => ListTile(
                      leading: CircleAvatar(
                        child: Text(comment.username[0].toUpperCase()),
                      ),
                      title: Text(comment.username),
                      subtitle: Text(comment.body),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              userName: widget.userName,
              postContent: widget.postContent,
              date: widget.date,
              numOfLikes: widget.numOfLikes,
              image: widget.imageUrl,
              profileImage: widget.profileImageUrl,
            ),
          ),
        );
      },
      child: Card(
        color: colorScheme.surface,
        margin: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Padding(
          padding: EdgeInsets.all(ScreenUtil().setSp(10)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  _buildAvatar(),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomFont(
                        text: widget.userName,
                        fontSize: ScreenUtil().setSp(15),
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CustomFont(
                            text: widget.date,
                            fontSize: ScreenUtil().setSp(12),
                            color: colorScheme.onSurfaceVariant,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(3)),
                          Icon(
                            Icons.public,
                            color: colorScheme.onSurfaceVariant,
                            size: ScreenUtil().setSp(15),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Icon(Icons.more_horiz),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              CustomFont(
                text: widget.postContent,
                fontSize: ScreenUtil().setSp(12),
                color: colorScheme.onSurface,
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              _buildPostImage(),
              SizedBox(height: ScreenUtil().setHeight(5)),
              (widget.adsMarket != '')
                  ? const SizedBox()
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton.icon(
                          onPressed: () {
                            setState(() {
                              _isLiked = !_isLiked;
                              widget.numOfLikes += _isLiked ? 1 : -1;
                            });
                          },
                          icon: Icon(
                            Icons.thumb_up,
                            color: colorScheme.primary,
                          ),
                          label: CustomFont(
                            text: (widget.numOfLikes == 0)
                                ? 'Like'
                                : widget.numOfLikes.toString(),
                            fontSize: ScreenUtil().setSp(12),
                            color: colorScheme.primary,
                          ),
                        ),
                        TextButton.icon(
                          onPressed: widget.postId == 0 ? null : _showComments,
                          icon: Icon(Icons.comment, color: colorScheme.primary),
                          label: CustomFont(
                            text: 'Comment',
                            fontSize: ScreenUtil().setSp(12),
                            color: colorScheme.primary,
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () {},
                          icon: Icon(Icons.redo, color: colorScheme.primary),
                          label: CustomFont(
                            text: 'Share',
                            fontSize: ScreenUtil().setSp(12),
                            color: colorScheme.primary,
                          ),
                        ),
                      ],
                    ),

              (widget.adsMarket != '')
                  ? const SizedBox()
                  : Row(
                      children: [
                        const Icon(Icons.person),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        Container(
                          padding: EdgeInsets.fromLTRB(
                            ScreenUtil().setSp(10),
                            0,
                            0,
                            0,
                          ),
                          alignment: Alignment.centerLeft,
                          height: ScreenUtil().setHeight(25),
                          width: ScreenUtil().setWidth(330),
                          decoration: BoxDecoration(
                            color: colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.all(
                              Radius.circular(ScreenUtil().setSp(10)),
                            ),
                          ),
                          child: CustomFont(
                            text: 'Write a comment...',
                            fontSize: ScreenUtil().setSp(11),
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),

              (widget.adsMarket != '')
                  ? Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 6.w,
                        vertical: 4.h,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomFont(
                                  text: 'MORE DETAILS',
                                  fontSize: 16.sp,
                                  color: colorScheme.onSurface,
                                ),
                                SizedBox(height: 2.h),
                                CustomFont(
                                  text: widget.adsMarket,
                                  fontSize: 16.sp,
                                  color: colorScheme.onSurface,
                                  fontWeight: FontWeight.bold,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 8.w),
                          CustomInkwellButton(
                            width: 90.w,
                            height: 40.h,
                            icon: Icon(
                              Icons.arrow_right_alt,
                              color: FB_LIGHT_PRIMARY,
                            ),
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DetailScreen(
                                  userName: widget.userName,
                                  postContent: widget.postContent,
                                  date: widget.date,
                                  numOfLikes: widget.numOfLikes,
                                  image: widget.imageUrl,
                                  profileImage: widget.profileImageUrl,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  : const SizedBox(),

              SizedBox(
                height: widget.adsMarket != ''
                    ? ScreenUtil().setHeight(4)
                    : ScreenUtil().setHeight(10),
              ),

              (widget.adsMarket != '')
                  ? const SizedBox()
                  : CustomFont(
                      text: 'View comments',
                      fontSize: ScreenUtil().setSp(12),
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSurface,
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
