import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_info.dart';
import 'detail_screen.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> posts = [
      {
        'userName': 'Vince Tupas',
        'content': 'NO PICNICS ALLOWED.',
        'likes': 100,
        'date': 'October 11',
        'profileImageUrl': 'assets/images/avatar1.jpeg',
        'imageUrl': 'assets/images/post1.jpeg',
      },
      {
        'userName': 'cocon',
        'content': '#Malungcat.',
        'likes': 230,
        'date': 'December 2',
        'profileImageUrl': 'assets/images/avatar2.jpeg',
        'imageUrl': 'assets/images/post2.jpeg',
      },
      {
        'userName': 'Max Verstappen',
        'content': 'Bang Bang! Bang Bang!',
        'likes': 180,
        'date': 'December 5',
        'profileImageUrl': 'assets/images/avatar3.jpg',
        'imageUrl': 'assets/images/post3.jpg',
      },
      {
        'userName': 'Rob',
        'content': 'Working on our Flutter lab activities!hehehe',
        'likes': 90,
        'date': 'November 30',
        'profileImageUrl': 'assets/images/avatar4.jpeg',
        'imageUrl': '',
      },
      {
        'userName': 'NU CCIT-SC',
        'content': 'Time to show that magic on the court, Wizards!',
        'likes': 45,
        'date': 'November 15',
        'profileImageUrl': 'assets/images/avatar5.jpeg',
        'imageUrl': 'assets/images/post5.jpeg',
      },
      {
        'userName': 'Travis Scott',
        'content': '"Creating my own path."',
        'likes': 90,
        'date': 'November 30',
        'profileImageUrl': 'assets/images/avatar6.jpg',
        'imageUrl': '',
      },
      {
        'userName': 'Lewis Hamilton',
        'content': 'Basic guys GGS!',
        'likes': 180,
        'date': 'December 5',
        'profileImageUrl': 'assets/images/avatar7.jpg',
        'imageUrl': 'assets/images/post7.jpg',
      },
      {
        'userName': 'Kanye West',
        'content': 'Ang daming ACTIVITIES!!!',
        'likes': 90,
        'date': 'November 30',
        'profileImageUrl': 'assets/images/avatar8.jpg',
        'imageUrl': '',
      },
      {
        'userName': 'Charles Leclerc',
        'content': 'aray ko pooo!',
        'likes': 180,
        'date': 'December 5',
        'profileImageUrl': 'assets/images/avatar9.jpg',
        'imageUrl': 'assets/images/post9.jpg',
      },
    ];

    final List<Map<String, dynamic>> notifications = [
      {'postIndex': 1, 'description': 'Liked your post.'},
      {'postIndex': 2, 'description': 'Commented on your post.'},
      {'postIndex': 3, 'description': 'Posted a new update.'},
      {'postIndex': 4, 'description': 'Shared a new announcement.'},
      {'postIndex': 5, 'description': 'Liked your post.'},
      {'postIndex': 6, 'description': 'Reacted to your photo.'},
      {'postIndex': 7, 'description': 'Commented: "Ang daming ACTIVITIES!!!"'},
      {'postIndex': 8, 'description': 'Mentioned you in a post.'},
      {'postIndex': 0, 'description': 'Updated his post.'},
    ];

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: ListView.separated(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          itemCount: notifications.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final n = notifications[index];
            final int postIndex = n['postIndex'] as int;

            final p = posts[postIndex];

            return CustomInformation(
              name: p['userName'],
              post: p['content'],
              description: n['description'],
              date: p['date'],
              numOfLikes: p['likes'],
              profileImageUrl: p['profileImageUrl'] ?? '',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailScreen(
                      userName: p['userName'],
                      postContent: p['content'],
                      date: p['date'],
                      numOfLikes: p['likes'],
                      image: (p['hasImage'] == true) ? (p['image'] ?? '') : '',
                      profileImage: p['profileImageUrl'] ?? '',
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
