import 'package:flutter/material.dart';
import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  static const List<Map<String, dynamic>> posts = [
    {
      'userName': 'Cyrus Robles',
      'postContent': 'Starting the week with a positive mindset. Kamusta, everyone?',
      'numLikes': 100,
      'date': 'November 22, 2026',
      'hasImage': false,
    },
    {
      'userName': 'Roben Juanatas',
      'postContent': 'Kicking off the holiday season with good friends and great memories!',
      'numLikes': 200,
      'date': 'November 23, 2026',
      'hasImage': true,
      'imageUrl': 'assets/images/photo1.jpg',
    },
    {
      'userName': 'Alyssa Mendoza',
      'postContent': 'A little progress every day adds up to big results.',
      'numLikes': 86,
      'date': 'November 24, 2026',
      'hasImage': false,
    },
    {
      'userName': 'Joshua Reyes',
      'postContent': 'Weekend basketball session. Thank you, team!',
      'numLikes': 154,
      'date': 'November 24, 2026',
      'hasImage': true,
      'imageUrl': 'assets/images/photo2.jpg',
    },
    {
      'userName': 'Mika Santos',
      'postContent': 'Coffee, music, and a quiet afternoon. Perfect combination.',
      'numLikes': 73,
      'date': 'November 25, 2026',
      'hasImage': false,
    },
    {
      'userName': 'Daniel Cruz',
      'postContent': 'Finally finished our group activity. Great job, everyone!',
      'numLikes': 121,
      'date': 'November 26, 2026',
      'hasImage': true,
      'imageUrl': 'assets/images/photo3.jpg',
    },
    {
      'userName': 'Bea Garcia',
      'postContent': 'Keep showing up for yourself. Small steps still count.',
      'numLikes': 98,
      'date': 'November 27, 2026',
      'hasImage': false,
    },
    {
      'userName': 'Marco Villanueva',
      'postContent': 'Exploring new places and making new memories.',
      'numLikes': 211,
      'date': 'November 28, 2026',
      'hasImage': true,
      'imageUrl': 'assets/images/photo3.jpg',
    },
    {
      'userName': 'Trisha Flores',
      'postContent': 'Reminder: be kind to yourself and to the people around you.',
      'numLikes': 65,
      'date': 'November 29, 2026',
      'hasImage': false,
    },
    {
      'userName': 'Enzo Ramirez',
      'postContent': 'Have a productive week ahead, Connectly community!',
      'numLikes': 132,
      'date': 'November 30, 2026',
      'hasImage': true,
      'imageUrl': 'assets/images/photo5.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];

     
return PostCard(
  userName: post['userName'] as String,
  postContent: post['postContent'] as String,
  numLikes: post['numLikes'] as int,
  date: post['date'] as String,
  hasImage: post['hasImage'] as bool,
  imageUrl: post['imageUrl'] as String?,
  imageIsAsset: true,
);

      },
    );
  }
}