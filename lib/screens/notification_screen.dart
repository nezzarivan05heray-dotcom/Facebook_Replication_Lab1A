import 'package:flutter/material.dart';
import '../widgets/custom_info.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const List<Map<String, String>> notifications = [
    {
      'name': 'Alyssa Mendoza',
      'post': 'liked your post.',
      'description': 'Your post: Small steps still count.',
      'time': '2 minutes ago',
    },
    {
      'name': 'Joshua Reyes',
      'post': 'commented on your post.',
      'description': 'Great work! Keep it up.',
      'time': '15 minutes ago',
    },
    {
      'name': 'Mika Santos',
      'post': 'shared your post.',
      'description': 'Your weekend update was shared.',
      'time': '35 minutes ago',
    },
    {
      'name': 'Daniel Cruz',
      'post': 'mentioned you in a comment.',
      'description': 'We should work together on this!',
      'time': '1 hour ago',
    },
    {
      'name': 'Bea Garcia',
      'post': 'liked your photo.',
      'description': 'Your recent photo received a like.',
      'time': '2 hours ago',
    },
    {
      'name': 'Marco Villanueva',
      'post': 'sent you a friend request.',
      'description': 'You may know each other.',
      'time': '3 hours ago',
    },
    {
      'name': 'Trisha Flores',
      'post': 'commented on your photo.',
      'description': 'Love this moment!',
      'time': '4 hours ago',
    },
    {
      'name': 'Enzo Ramirez',
      'post': 'liked your post.',
      'description': 'Your post is getting attention.',
      'time': '5 hours ago',
    },
    {
      'name': 'Cyrus Robles',
      'post': 'mentioned you in a post.',
      'description': 'Thanks for joining us!',
      'time': 'Yesterday',
    },
    {
      'name': 'Roben Juanatas',
      'post': 'shared a memory with you.',
      'description': 'Look back at this moment.',
      'time': 'Yesterday',
    },
    {
      'name': 'Alyssa Mendoza',
      'post': 'started following you.',
      'description': 'You are now connected.',
      'time': 'Yesterday',
    },
    {
      'name': 'Joshua Reyes',
      'post': 'reacted to your comment.',
      'description': 'They reacted to your reply.',
      'time': 'Yesterday',
    },
    {
      'name': 'Mika Santos',
      'post': 'invited you to an event.',
      'description': 'Community Hangout this weekend.',
      'time': '2 days ago',
    },
    {
      'name': 'Daniel Cruz',
      'post': 'liked your comment.',
      'description': 'Your comment received a like.',
      'time': '2 days ago',
    },
    {
      'name': 'Bea Garcia',
      'post': 'sent you a friend request.',
      'description': 'Accept to connect with Bea.',
      'time': '2 days ago',
    },
    {
      'name': 'Marco Villanueva',
      'post': 'commented on your post.',
      'description': 'That looks amazing!',
      'time': '3 days ago',
    },
    {
      'name': 'Trisha Flores',
      'post': 'liked your photo.',
      'description': 'Your photo received a like.',
      'time': '3 days ago',
    },
    {
      'name': 'Enzo Ramirez',
      'post': 'shared your post.',
      'description': 'Your update was shared.',
      'time': '4 days ago',
    },
    {
      'name': 'Cyrus Robles',
      'post': 'reacted to your post.',
      'description': 'Your post received a reaction.',
      'time': '4 days ago',
    },
    {
      'name': 'Roben Juanatas',
      'post': 'started following you.',
      'description': 'You have a new follower.',
      'time': '5 days ago',
    },
  ];


  static const List<String> avatarImages = [
    'assets/images/photo1.jpg',
    'assets/images/photo2.jpg',
    'assets/images/photo3.jpg',
    'assets/images/photo4.jpg',
    'assets/images/photo5.jpg',
    'assets/images/photo6.jpg',
  ];


  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: notifications.length,
      separatorBuilder: (context, index) =>
          const Divider(height: 1),
      itemBuilder: (context, index) {
        final item = notifications[index];

        
return CustomInfo(
  name: item['name']!,
  post: item['post']!,
  description: item['description']!,
  time: item['time']!,
  isRead: index > 5,
  avatarUrl: avatarImages[index % avatarImages.length],
  avatarIsAsset: true,
);

      },
    );
  }
}