import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tupas_mobprog/constants.dart';
import '../widgets/custom_font.dart';

class DetailScreen extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;

  final String image;
  final String profileImage;

  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.image = '',
    this.profileImage = '',
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int likes;
  bool isLiked = false;

  bool _isNetworkImage(String url) {
    return url.startsWith('http://') || url.startsWith('https://');
  }

  Widget _buildHeaderImage() {
    if (widget.image.isEmpty) {
      return const SizedBox();
    }

    if (_isNetworkImage(widget.image)) {
      return CachedNetworkImage(
        imageUrl: widget.image,
        width: double.infinity,
        height: 260.h,
        fit: BoxFit.cover,
        progressIndicatorBuilder: (context, url, downloadProgress) =>
            CircularProgressIndicator(
              color: FB_DARK_PRIMARY,
              value: downloadProgress.progress,
            ),
        errorWidget: (context, url, error) => Container(
          height: 260.h,
          color: Colors.grey.shade300,
          child: const Icon(Icons.error),
        ),
      );
    }

    return Image.asset(
      widget.image,
      width: double.infinity,
      height: 260.h,
      fit: BoxFit.cover,
    );
  }

  Widget _buildProfileAvatar() {
    if (widget.profileImage.isEmpty) {
      return CircleAvatar(
        radius: 22.sp,
        backgroundColor: Colors.grey.shade300,
        child: const Icon(Icons.person),
      );
    }

    if (_isNetworkImage(widget.profileImage)) {
      return ClipOval(
        child: CachedNetworkImage(
          imageUrl: widget.profileImage,
          width: 44.sp,
          height: 44.sp,
          fit: BoxFit.cover,
          progressIndicatorBuilder: (context, url, downloadProgress) =>
              CircularProgressIndicator(
                color: FB_DARK_PRIMARY,
                value: downloadProgress.progress,
              ),
          errorWidget: (context, url, error) => CircleAvatar(
            radius: 22.sp,
            backgroundColor: Colors.grey.shade300,
            child: const Icon(Icons.person),
          ),
        ),
      );
    }

    return CircleAvatar(
      radius: 22.sp,
      backgroundImage: AssetImage(widget.profileImage),
    );
  }

  @override
  void initState() {
    super.initState();
    likes = widget.numOfLikes;
  }

  void toggleLike() {
    setState(() {
      isLiked = !isLiked;
      likes += isLiked ? 1 : -1;
      if (likes < 0) likes = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        backgroundColor: colorScheme.surface,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: true,
        title: CustomFont(
          text: widget.userName,
          fontSize: 18.sp,
          color: colorScheme.onSurface,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeaderImage(),
            SizedBox(height: 12.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                children: [
                  _buildProfileAvatar(),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomFont(
                          text: widget.userName,
                          fontSize: 16.sp,
                          color: colorScheme.onSurface,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          children: [
                            CustomFont(
                              text: widget.date,
                              fontSize: 12.sp,
                              color: colorScheme.onSurfaceVariant,
                            ),
                            SizedBox(width: 4.w),
                            Icon(
                              Icons.public,
                              size: 14.sp,
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.more_horiz),
                ],
              ),
            ),
            SizedBox(height: 10.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Align(
                alignment: Alignment.centerLeft,
                child: CustomFont(
                  text: widget.postContent,
                  fontSize: 14.sp,
                  color: colorScheme.onSurface,
                ),
              ),
            ),
            SizedBox(height: 18.h),
            const Divider(height: 1),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: toggleLike,
                    icon: Icon(
                      Icons.thumb_up,
                      color: isLiked
                          ? colorScheme.primary
                          : colorScheme.onSurfaceVariant,
                    ),
                    label: CustomFont(
                      text: likes.toString(),
                      fontSize: 12.sp,
                      color: isLiked
                          ? colorScheme.primary
                          : colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.comment, color: colorScheme.primary),
                    label: CustomFont(
                      text: 'Comment',
                      fontSize: 12.sp,
                      color: colorScheme.primary,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.redo, color: colorScheme.primary),
                    label: CustomFont(
                      text: 'Share',
                      fontSize: 12.sp,
                      color: colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
