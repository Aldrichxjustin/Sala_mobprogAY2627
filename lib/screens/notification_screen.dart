import 'package:material_ui/material_ui.dart';

import '../widgets/custom_info.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const List<CustomInformation> notifications = [
    CustomInformation(
      title: 'Cyrus reacted to your post',
      message: 'Aldrich, your latest post got a like.',
      time: 'Just now',
    ),
    CustomInformation(
      title: 'Roben shared a photo',
      message: 'Roben added 3 new photos.',
      time: '2 minutes ago',
      imageAsset: 'assets/images/2222.jpg',
      profileImageUrl: 'https://picsum.photos/id/1005/100/100',
    ),
    CustomInformation(
      title: 'New friend request',
      message: 'Maria Santos sent you a friend request.',
      time: '8 minutes ago',
    ),
    CustomInformation(
      title: 'Community update',
      message: 'ICpEP-NCR posted an announcement.',
      time: '12 minutes ago',
    ),
    CustomInformation(
      title: 'Comment on your post',
      message: 'Juan commented: “Nice work!”',
      time: '20 minutes ago',
    ),
    CustomInformation(
      title: 'Event reminder',
      message: 'Mobile Programming Workshop starts tomorrow.',
      time: '35 minutes ago',
      isUnread: false,
    ),
    CustomInformation(
      title: 'Aldrich tagged you',
      message: 'You were tagged in a photo.',
      time: '1 hour ago',
      imageUrl: 'https://picsum.photos/id/237/800/400',
    ),
    CustomInformation(
      title: 'Post milestone',
      message: 'Your post reached 100 reactions.',
      time: '2 hours ago',
    ),
    CustomInformation(
      title: 'Group invitation',
      message: 'You were invited to join Flutter Builders.',
      time: '3 hours ago',
      isUnread: false,
    ),
    CustomInformation(
      title: 'Friend activity',
      message: 'Ana and 4 others liked your photo.',
      time: '4 hours ago',
    ),
    CustomInformation(
      title: 'Memory reminder',
      message: 'You shared this moment 2 years ago.',
      time: 'Yesterday',
    ),
    CustomInformation(
      title: 'New follower',
      message: 'Karl started following you.',
      time: 'Yesterday',
    ),
    CustomInformation(
      title: 'Page update',
      message: 'The campus page posted a new update.',
      time: 'Yesterday',
      isUnread: false,
    ),
    CustomInformation(
      title: 'Birthday reminder',
      message: 'It is Miguel’s birthday today.',
      time: 'Yesterday',
    ),
    CustomInformation(
      title: 'Live video',
      message: 'Robles Social Live is starting soon.',
      time: 'Monday',
    ),
    CustomInformation(
      title: 'Comment reply',
      message: 'Pat replied to your comment.',
      time: 'Monday',
      isUnread: false,
    ),
    CustomInformation(
      title: 'Security alert',
      message: 'A new login was detected on your account.',
      time: 'Sunday',
    ),
    CustomInformation(
      title: 'Post approved',
      message: 'Your community post has been approved.',
      time: 'Sunday',
    ),
    CustomInformation(
      title: 'Photo tagged',
      message: '2 new photos include you.',
      time: 'Saturday',
      isUnread: false,
    ),
    CustomInformation(
      title: 'Weekly summary',
      message: 'See your activity from this week.',
      time: 'Last week',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: notifications.length,
      separatorBuilder: (_, _) =>
          Divider(height: 1, color: Colors.grey.shade200),
      itemBuilder: (context, index) =>
          CustomInfoCard(notification: notifications[index]),
    );
  }
}
