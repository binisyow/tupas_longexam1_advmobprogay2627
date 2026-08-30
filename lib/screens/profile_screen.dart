import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../widgets/custom_button.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_dialogs.dart';
import '../models/user.dart';
import '../models/post.dart';
import '../services/post_service.dart';

class ProfileScreen extends StatelessWidget {
  final User user;
  const ProfileScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: colorScheme.surface,
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverToBoxAdapter(child: _ProfileHeader(user: user)),
            SliverPersistentHeader(
              pinned: true,
              delegate: _TabBarDelegate(
                TabBar(
                  indicatorColor: colorScheme.primary,
                  labelColor: colorScheme.onSurface,
                  tabs: const [
                    Tab(text: "Posts"),
                    Tab(text: "About"),
                    Tab(text: "Photos"),
                  ],
                ),
              ),
            ),
          ],
          body: TabBarView(
            children: [
              _PostsTab(user: user),
              const _AboutTab(),
              const _PhotosTab(),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  final User user;
  const _ProfileHeader({required this.user});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            CachedNetworkImage(
              imageUrl:
                  'https://i.pinimg.com/736x/50/5e/8e/505e8eb54f13df32462afc23242e1bf7.jpg',
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
              placeholder: (_, __) => Container(
                height: 200,
                color: colorScheme.surfaceContainerHighest,
              ),
            ),

            Positioned(
              bottom: -50,
              left: 20,
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: colorScheme.surface,
                    child: ClipOval(
                      child: CachedNetworkImage(
                        imageUrl:
                            'https://i.pinimg.com/1200x/4f/c7/4b/4fc74b0567a6de8369479c14746c2216.jpg',
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: CircleAvatar(
                      radius: 15,
                      backgroundColor: colorScheme.surface,
                      child: Icon(
                        Icons.camera_alt,
                        size: 16,
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        SizedBox(height: 55.h),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                user.fullName,
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 10.h),

              Row(
                children: const [
                  _Stat(value: "666", label: "followers"),
                  _Dot(),
                  _Stat(value: "67", label: "following"),
                ],
              ),

              SizedBox(height: 10.h),

              Row(
                children: [
                  CustomButton(
                    buttonName: "Follow",
                    buttonType: CustomButtonType.filled,
                    onPressed: () {},
                  ),
                  SizedBox(width: 10.w),
                  CustomButton(
                    buttonName: "Message",
                    buttonType: CustomButtonType.outlined,
                    onPressed: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/* ================= TAB BAR DELEGATE ================= */

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;
  _TabBarDelegate(this.tabBar);

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Theme.of(context).colorScheme.surface,
      child: tabBar,
    );
  }

  @override
  bool shouldRebuild(covariant _TabBarDelegate oldDelegate) => false;
}

/* ================= POSTS TAB ================= */

class _PostsTab extends StatelessWidget {
  final User user;
  const _PostsTab({required this.user});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Post>>(
      future: PostService().getPostsByUser(user.id),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Could not load posts: ${snapshot.error}'));
        }
        final posts = snapshot.data ?? const <Post>[];
        if (posts.isEmpty) return const Center(child: Text('No posts yet.'));
        return ListView.builder(
          itemCount: posts.length,
          itemBuilder: (context, index) {
            final post = posts[index];
            return PostCard(
              postId: post.id,
              userName: user.fullName,
              postContent: '${post.title}\n${post.body}',
              numOfLikes: post.reactions,
              date: 'Post ${post.id}',
              profileImageUrl: user.image,
            );
          },
        );
      },
    );
  }
}

/* ================= ABOUT TAB ================= */

class _AboutTab extends StatelessWidget {
  const _AboutTab();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.w),
      child: const Text(
        "BS Information Technology - Mobile & Web Application\n\n"
        "📍 Philippines\n"
        "📧 binisyows@gmail.com",
      ),
    );
  }
}

class _PhotosTab extends StatelessWidget {
  const _PhotosTab();

  @override
  Widget build(BuildContext context) {
    final List<String> photoUrls = [
      'https://i.pinimg.com/736x/5f/b3/9f/5fb39f97fc926b5cf8c52ae3c9fa290b.jpg',
      'https://i.pinimg.com/1200x/4f/c7/4b/4fc74b0567a6de8369479c14746c2216.jpg',
      'https://i.pinimg.com/736x/e1/cf/42/e1cf4269e3ebb9f6760f41446dd02830.jpg',
      'https://i.pinimg.com/1200x/72/63/71/7263711ed659d0aca809ae62996bd8b3.jpg',
      'https://i.pinimg.com/736x/63/dd/04/63dd0428444af729574803ce65be4f29.jpg',
      'https://i.pinimg.com/736x/64/ba/ec/64baec6800c18771911873528d7114cc.jpg',
      'https://i.pinimg.com/1200x/96/14/a2/9614a2efd299f51be9bec6de526c1f73.jpg',
      'https://i.pinimg.com/1200x/94/f7/1c/94f71c5be81cbfb45e3fcb10195be61a.jpg',
    ];

    return GridView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: photoUrls.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        final imageUrl = photoUrls[index];

        return GestureDetector(
          onTap: () => customShowImageDialog(context, imageUrl: imageUrl),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: CachedNetworkImage(
              imageUrl: imageUrl,
              fit: BoxFit.cover,
              placeholder: (_, __) => Container(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
              ),
              errorWidget: (_, __, ___) => const Icon(Icons.error),
            ),
          ),
        );
      },
    );
  }
}

class _Stat extends StatelessWidget {
  final String value;
  final String label;
  const _Stat({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          value,
          style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold),
        ),
        SizedBox(width: 6.w),
        Text(
          label,
          style: TextStyle(
            fontSize: 15.sp,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Icon(
        Icons.circle,
        size: 5.sp,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    );
  }
}
