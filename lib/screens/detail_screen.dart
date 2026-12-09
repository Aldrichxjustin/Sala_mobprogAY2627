import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../constants.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.imageUrl,
    this.imageAsset,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? imageUrl;
  final String? imageAsset;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _numOfLikes;

  @override
  void initState() {
    super.initState();
    _numOfLikes = widget.numOfLikes;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text(widget.userName)),
      body: ListView(
        padding: EdgeInsets.only(bottom: 24.h),
        children: [
          _DetailPostImage(
            imageUrl: widget.imageUrl,
            imageAsset: widget.imageAsset,
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(18.w, 16.h, 18.w, 12.h),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 23.r,
                  backgroundColor: fbLightPrimary,
                  child: Text(
                    widget.userName.isEmpty
                        ? '?'
                        : widget.userName[0].toUpperCase(),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.userName,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${widget.date}  ·  Public',
                      style: TextStyle(fontSize: 12.sp, color: Colors.grey),
                    ),
                  ],
                ),
                const Spacer(),
                IconButton(
                  tooltip: 'More options',
                  onPressed: () {},
                  icon: const Icon(Icons.more_horiz),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 8.h),
            child: Text(
              widget.postContent,
              style: TextStyle(fontSize: 17.sp, color: Colors.black87),
            ),
          ),
          SizedBox(height: 18.h),
          Divider(height: 1, color: Colors.grey.shade300),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
            child: Row(
              children: [
                Expanded(
                  child: TextButton.icon(
                    onPressed: () => setState(() => _numOfLikes++),
                    icon: const Icon(Icons.thumb_up, color: fbDarkPrimary),
                    label: Text(
                      _numOfLikes == 0 ? 'Like' : '$_numOfLikes',
                      style: const TextStyle(color: fbDarkPrimary),
                    ),
                  ),
                ),
                Expanded(
                  child: TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.mode_comment, color: fbDarkPrimary),
                    label: const Text(
                      'Comment',
                      style: TextStyle(color: fbDarkPrimary),
                    ),
                  ),
                ),
                Expanded(
                  child: TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.share, color: fbDarkPrimary),
                    label: const Text(
                      'Share',
                      style: TextStyle(color: fbDarkPrimary),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailPostImage extends StatelessWidget {
  const _DetailPostImage({this.imageUrl, this.imageAsset});

  final String? imageUrl;
  final String? imageAsset;

  @override
  Widget build(BuildContext context) {
    final asset = imageAsset?.trim();
    final url = imageUrl?.trim();
    if ((asset == null || asset.isEmpty) && (url == null || url.isEmpty)) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      width: double.infinity,
      height: 330.h,
      child: asset != null && asset.isNotEmpty
          ? Image.asset(
              asset,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => const _DetailImageFallback(),
            )
          : Image.network(
              url!,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => const _DetailImageFallback(),
            ),
    );
  }
}

class _DetailImageFallback extends StatelessWidget {
  const _DetailImageFallback();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.grey.shade100,
      child: Icon(Icons.image_outlined, size: 48.sp, color: Colors.grey),
    );
  }
}
