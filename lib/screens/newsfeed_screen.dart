import 'package:material_ui/material_ui.dart';

import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  static const List<Map<String, Object>> posts = [
    {
      'user': 'Cyrus Robles',
      'content': 'Kamusta, everyone! Excited for another week of learning.',
      'likes': 100,
      'comments': 12,
      'date': 'December 1',
      'image': 'assets/images/learning first photo replace this.webp',
    },
    {
      'user': 'Roben Juanatas',
      'content': 'Kicking off the holiday season with ICpEP-NCR!',
      'likes': 200,
      'comments': 42,
      'date': 'November 30',
      'image': 'assets/images/christmas season.jpg',
    },
    {
      'user': 'Maria Santos',
      'content': 'Finished my Flutter practice screen today.',
      'likes': 86,
      'comments': 9,
      'date': 'November 29',
    },
    {
      'user': 'Juan Dela Cruz',
      'content': 'Team meeting highlights for our mobile app project.',
      'likes': 154,
      'comments': 21,
      'date': 'November 28',
      'image': 'assets/images/2222.jpg',
    },
    {
      'user': 'Ana Reyes',
      'content': 'A productive study session with friends.',
      'likes': 73,
      'comments': 7,
      'date': 'November 27',
    },
    {
      'user': 'Miguel Torres',
      'content': 'Sharing a photo from today\'s campus event.',
      'likes': 118,
      'comments': 18,
      'date': 'November 26',
      'image': 'assets/images/campus event.png',
    },
    {
      'user': 'Pat Rivera',
      'content': 'Remember to review your code before submitting.',
      'likes': 64,
      'comments': 5,
      'date': 'November 25',
    },
    {
      'user': 'Karl Mendoza',
      'content': 'Flutter widgets make UI building much faster.',
      'likes': 92,
      'comments': 14,
      'date': 'November 24',
    },
    {
      'user': 'Nica Flores',
      'content': 'Late-night coding, but the feature is finally done.',
      'likes': 131,
      'comments': 16,
      'date': 'November 23',
    },
    {
      'user': 'Aldrich Sala',
      'content': 'Lab Activity 2A is complete!',
      'likes': 175,
      'comments': 23,
      'date': 'November 22',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        final imageAsset = post['image'] as String?;
        final imageUrl = post['imageUrl'] as String?;
        return PostCard(
          userName: post['user'] as String,
          postContent: post['content'] as String,
          numOfLikes: post['likes'] as int,
          numOfComments: post['comments'] as int,
          date: post['date'] as String,
          hasImage: imageAsset != null || imageUrl != null,
          imageAsset: imageAsset,
          imageUrl: imageUrl,
        );
      },
    );
  }
}
