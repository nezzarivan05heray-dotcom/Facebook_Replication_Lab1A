
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final String profileName = 'Nezzar Ivan M. Heray';
  int followers = 1250;
  final int following = 350;
  bool isFollowing = false;

  final List<String> photos = [
    'assets/images/photo1.jpg',
    'assets/images/photo2.jpg',
    'assets/images/photo3.jpg',
    'assets/images/photo4.jpg',
    'assets/images/photo5.jpg',
    'assets/images/photo6.jpg',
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
    return Column(
      children: [
        _buildProfileHeader(),
        TabBar(
          controller: _tabController,
          labelColor: fbPrimary,
          unselectedLabelColor: Colors.blueGrey,
          indicatorColor: fbPrimary,
          tabs: const [
            Tab(text: 'Posts'),
            Tab(text: 'About'),
            Tab(text: 'Photos'),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildPostsTab(),
              _buildAboutTab(),
              _buildPhotosTab(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProfileHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Image.asset(
              'assets/images/Background.jpg',
              width: double.infinity,
              height: 170.h,
              fit: BoxFit.cover,
            ),
            Positioned(
              left: 20.w,
              bottom: -45.h,
              child: CircleAvatar(
                radius: 52.r,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 48.r,
                  backgroundImage:
                      const AssetImage('assets/images/Profile.jpg'),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 55.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                profileName,
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                  color: fbDarkPrimary,
                ),
              ),
              SizedBox(height: 12.h),
              Row(
                children: [
                  Text(
                    '$followers Followers',
                    style: TextStyle(fontSize: 13.sp),
                  ),
                  SizedBox(width: 18.w),
                  Text(
                    '$following Following',
                    style: TextStyle(fontSize: 13.sp),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      buttonType: 'elevated',
                      buttonName: isFollowing ? 'Following' : 'Follow',
                      fontColor: Colors.white,
                      outlineColor: fbPrimary,
                      onPressed: () {
                        setState(() {
                          isFollowing = !isFollowing;
                          followers += isFollowing ? 1 : -1;
                        });
                      },
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: CustomButton(
                      buttonType: 'outlined',
                      buttonName: 'Message',
                      fontColor: fbPrimary,
                      outlineColor: fbPrimary,
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Message button pressed.'),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 12.h),
      ],
    );
  }

  Widget _buildPostsTab() {
    return ListView(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      children: [
        
PostCard(
  userName: profileName,
  postContent: 'Enjoying my day!',
  date: 'Today',
  numLikes: 25,
  hasImage: true,
  imageUrl: 'assets/images/photo1.jpg',
  imageIsAsset: true,
  avatarUrl: 'assets/images/Profile.jpg',
  avatarIsAsset: true,
),

        PostCard(
          userName: profileName,
          postContent: 'Another great memory with friends.',
          date: 'Yesterday',
          numLikes: 42,
        ),
        PostCard(
          userName: profileName,
          postContent: 'Working on my Flutter project.',
          date: '2 days ago',
          numLikes: 18,
        ),
      ],
    );
  }

  Widget _buildAboutTab() {
    return ListView(
      padding: EdgeInsets.all(15.w),
      children: const [
        CustomInfo.about(
          name: 'Name',
          description: 'Nezzar Ivan M. Heray',
        ),
        CustomInfo.about(
          name: 'Education',
          description: 'Bachelor of Science in Information Technology',
        ),
        CustomInfo.about(
          name: 'University',
          description: 'National University',
        ),
        CustomInfo.about(
          name: 'Section',
          description: 'BSIT-MWA - INF-242',
        ),
        CustomInfo.about(
          name: 'Interests',
          description: 'Technology, programming, and basketball',
        ),
      ],
    );
  }

  Widget _buildPhotosTab() {
    return GridView.count(
      padding: EdgeInsets.all(8.w),
      crossAxisCount: 3,
      mainAxisSpacing: 6.h,
      crossAxisSpacing: 6.w,
      children: photos.map((photo) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(8.r),
          child: Image.asset(
            photo,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: Colors.grey.shade300,
                child: const Icon(Icons.broken_image),
              );
            },
          ),
        );
      }).toList(),
    );
  }
}
