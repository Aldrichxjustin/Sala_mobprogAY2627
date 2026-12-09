import 'package:material_ui/material_ui.dart';

import '../constants.dart';

class CustomInfo {
  const CustomInfo({
    required this.title,
    required this.message,
    required this.time,
    this.isUnread = true,
    this.imageAsset,
    this.imageUrl,
  });

  final String title;
  final String message;
  final String time;
  final bool isUnread;
  final String? imageAsset;
  final String? imageUrl;
}

class CustomInfoCard extends StatelessWidget {
  const CustomInfoCard({super.key, required this.notification});

  final CustomInfo notification;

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
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
                ),
                const SizedBox(height: 5),
                Text(
                  notification.time,
                  style: TextStyle(fontSize: 12, color: fbSecondary),
                ),
              ],
            ),
          ),
          if (notification.imageAsset != null ||
              notification.imageUrl != null) ...[
            const SizedBox(width: 8),
            _CustomInfoImage(
              imageAsset: notification.imageAsset,
              imageUrl: notification.imageUrl,
            ),
          ],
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

class _CustomInfoImage extends StatelessWidget {
  const _CustomInfoImage({this.imageAsset, this.imageUrl});

  final String? imageAsset;
  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    final asset = imageAsset?.trim();
    final url = imageUrl?.trim();

    Widget image;
    if (asset != null && asset.isNotEmpty) {
      image = Image.asset(asset, fit: BoxFit.cover);
    } else if (url != null && url.isNotEmpty) {
      image = Image.network(url, fit: BoxFit.cover);
    } else {
      image = const Icon(Icons.photo_outlined, color: Colors.grey);
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: SizedBox(
        width: 48,
        height: 48,
        child: Container(color: Colors.grey.shade100, child: image),
      ),
    );
  }
}
