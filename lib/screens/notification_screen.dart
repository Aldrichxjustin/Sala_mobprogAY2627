import 'package:material_ui/material_ui.dart';

import '../widgets/notification.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const List<NotificationItem> notifications = [
    NotificationItem(title: 'Cyrus reacted to your post', message: 'Aldrich, your latest post got a like.', time: 'Just now'),
    NotificationItem(title: 'Roben shared a photo', message: 'Roben added 3 new photos.', time: '2 minutes ago'),
    NotificationItem(title: 'New friend request', message: 'Maria Santos sent you a friend request.', time: '8 minutes ago'),
    NotificationItem(title: 'Community update', message: 'ICpEP-NCR posted an announcement.', time: '12 minutes ago'),
    NotificationItem(title: 'Comment on your post', message: 'Juan commented: “Nice work!”', time: '20 minutes ago'),
    NotificationItem(title: 'Event reminder', message: 'Mobile Programming Workshop starts tomorrow.', time: '35 minutes ago', isUnread: false),
    NotificationItem(title: 'Aldrich tagged you', message: 'You were tagged in a photo.', time: '1 hour ago'),
    NotificationItem(title: 'Post milestone', message: 'Your post reached 100 reactions.', time: '2 hours ago'),
    NotificationItem(title: 'Group invitation', message: 'You were invited to join Flutter Builders.', time: '3 hours ago', isUnread: false),
    NotificationItem(title: 'Friend activity', message: 'Ana and 4 others liked your photo.', time: '4 hours ago'),
    NotificationItem(title: 'Memory reminder', message: 'You shared this moment 2 years ago.', time: 'Yesterday'),
    NotificationItem(title: 'New follower', message: 'Karl started following you.', time: 'Yesterday'),
    NotificationItem(title: 'Page update', message: 'The campus page posted a new update.', time: 'Yesterday', isUnread: false),
    NotificationItem(title: 'Birthday reminder', message: 'It is Miguel’s birthday today.', time: 'Yesterday'),
    NotificationItem(title: 'Live video', message: 'Robles Social Live is starting soon.', time: 'Monday'),
    NotificationItem(title: 'Comment reply', message: 'Pat replied to your comment.', time: 'Monday', isUnread: false),
    NotificationItem(title: 'Security alert', message: 'A new login was detected on your account.', time: 'Sunday'),
    NotificationItem(title: 'Post approved', message: 'Your community post has been approved.', time: 'Sunday'),
    NotificationItem(title: 'Photo tagged', message: '2 new photos include you.', time: 'Saturday', isUnread: false),
    NotificationItem(title: 'Weekly summary', message: 'See your activity from this week.', time: 'Last week'),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: notifications.length,
      separatorBuilder: (_, _) => Divider(height: 1, color: Colors.grey.shade200),
      itemBuilder: (context, index) => NotificationCard(
        notification: notifications[index],
      ),
    );
  }
}
