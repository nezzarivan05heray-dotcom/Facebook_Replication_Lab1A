
import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsfeedCard(
          userName: 'Cyrus Robles',
          postContent: 'Kamusta',
          numLikes: 100,
          date: 'October 11',
        ),
        NewsfeedCard(
          userName: 'Roben Juanatas',
          postContent: 'Kicking off the holiday season with IceP-ENCR!',
          numLikes: 200,
          hasImage: true,
          date: 'December 2',
        ),
      ],
    );
  }
}
