import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  static const List<String> photos = [
    'assets/images/learning first photo replace this.webp',
    'assets/images/christmas season.jpg',
    'assets/images/26922.jpg',
    'assets/images/2222.jpg',
    'assets/images/learning first photo replace this.webp',
    'assets/images/christmas season.jpg',
    'assets/images/26922.jpg',
    'assets/images/2222.jpg',
    'assets/images/learning first photo replace this.webp',
    'assets/images/christmas season.jpg',
    'assets/images/26922.jpg',
    'assets/images/2222.jpg',
  ];

  static const List<Map<String, Object>> profilePosts = [
    {
      'content':
          'Learning Flutter layout widgets and building reusable screens.',
      'likes': 175,
      'comments': 23,
      'date': 'Today',
    },
    {
      'content':
          'Lab Activity 3A: Building a profile, posts, about, and photos.',
      'likes': 98,
      'comments': 12,
      'date': 'November 22',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        Container(
          height: 160.h,
          color: fbLightPrimary,
          child: Image.asset(
            'assets/images/26922.jpg',
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => const Center(
              child: Icon(Icons.photo, size: 48, color: Colors.white),
            ),
          ),
        ),
        Transform.translate(
          offset: Offset(0, -38.h),
          child: Column(
            children: [
              CircleAvatar(
                radius: 48.r,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 44.r,
                  backgroundColor: fbLightPrimary,
                  child: Text(
                    'A',
                    style: TextStyle(
                      fontSize: 34.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              Text(
                'Aldrich Sala',
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 8.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _ProfileCount(value: '1.2K', label: 'Followers'),
                  Container(
                    width: 1,
                    height: 34.h,
                    color: Colors.grey.shade300,
                  ),
                  _ProfileCount(value: '486', label: 'Following'),
                ],
              ),
              SizedBox(height: 12.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        label: 'Edit Profile',
                        buttonType: 'elevated',
                        onPressed: () {},
                      ),
                    ),
                    SizedBox(width: 8.w),
                    CustomButton(label: 'More', onPressed: () {}),
                  ],
                ),
              ),
            ],
          ),
        ),
        TabBar(
          controller: _tabController,
          labelColor: fbPrimary,
          unselectedLabelColor: Colors.grey,
          indicatorColor: fbPrimary,
          tabs: const [
            Tab(text: 'Posts'),
            Tab(text: 'About'),
            Tab(text: 'Photos'),
          ],
        ),
        SizedBox(
          height: 520.h,
          child: TabBarView(
            controller: _tabController,
            children: [
              ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                itemCount: profilePosts.length,
                itemBuilder: (context, index) {
                  final post = profilePosts[index];
                  final image = post['image'] as String?;
                  return PostCard(
                    userName: 'Aldrich Sala',
                    postContent: post['content'] as String,
                    numOfLikes: post['likes'] as int,
                    numOfComments: post['comments'] as int,
                    date: post['date'] as String,
                    hasImage: image != null,
                    imageAsset: image,
                  );
                },
              ),
              const _AboutTab(),
              GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.all(4.r),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 4,
                  crossAxisSpacing: 4,
                ),
                itemCount: photos.length,
                itemBuilder: (context, index) {
                  return Image.asset(
                    photos[index],
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      color: Colors.grey.shade200,
                      child: const Icon(Icons.photo_outlined),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProfileCount extends StatelessWidget {
  const _ProfileCount({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 100.w,
      child: Column(
        children: [
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(label, style: TextStyle(color: Colors.grey.shade700)),
        ],
      ),
    );
  }
}

class _AboutTab extends StatelessWidget {
  const _AboutTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(16.r),
      children: const [
        ListTile(
          leading: Icon(Icons.school_outlined),
          title: Text('National University'),
          subtitle: Text('College of Computing and Technologies'),
        ),
        ListTile(
          leading: Icon(Icons.favorite_border),
          title: Text('Relationship'),
          subtitle: Text('Single'),
        ),
        ListTile(
          leading: Icon(Icons.location_on_outlined),
          title: Text('Lives in'),
          subtitle: Text('Philippines'),
        ),
        ListTile(
          leading: Icon(Icons.code),
          title: Text('About'),
          subtitle: Text(
            'Mobile programming student interested in Flutter and app development.',
          ),
        ),
      ],
    );
  }
}
