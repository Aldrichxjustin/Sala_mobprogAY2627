import 'package:material_ui/material_ui.dart';

import '../constants.dart';

class NotificationItem {
  const NotificationItem({
    required this.title,
    required this.message,
    required this.time,
    this.isUnread = true,
  });

  final String title;
  final String message;
  final String time;
  final bool isUnread;
}

class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key,
    required this.notification,
  });

  final NotificationItem notification;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: notification.isUnread
          ? fbLightPrimary.withValues(alpha: 0.12)
          : Colors.transparent,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: fbPrimary,
            child: Icon(
              notification.isUnread
                  ? Icons.notifications_active
                  : Icons.notifications_none,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  notification.title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  notification.message,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade700,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  notification.time,
                  style: TextStyle(
                    fontSize: 12,
                    color: fbSecondary,
                  ),
                ),
              ],
            ),
          ),
          if (notification.isUnread)
            Container(
              width: 9,
              height: 9,
              decoration: BoxDecoration(
                color: fbPrimary,
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
    );
  }
}
