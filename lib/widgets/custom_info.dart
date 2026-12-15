
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';


class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    required this.time,
    this.isRead = false,
    this.avatarUrl,
    this.avatarIsAsset = false,
  }) : isAbout = false;

  const CustomInfo.about({
    super.key,
    required this.name,
    required this.description,
  })  : post = '',
        time = '',
        isRead = true,
        isAbout = true,
        avatarUrl = null,
        avatarIsAsset = false;

  final String name;
  final String post;
  final String description;
  final String time;
  final bool isRead;
  final bool isAbout;
  final String? avatarUrl;
  final bool avatarIsAsset;


  @override
  Widget build(BuildContext context) {
    if (isAbout) {
      return Container(
        width: double.infinity,
        margin: EdgeInsets.symmetric(vertical: 6.h),
        padding: EdgeInsets.all(15.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.bold,
                color: fbDarkPrimary,
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              description,
              style: TextStyle(
                fontSize: 13.sp,
                color: Colors.blueGrey.shade700,
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      color: isRead ? Colors.white : const Color(0xFFEEF0FF),
      padding: EdgeInsets.symmetric(
        horizontal: 15.w,
        vertical: 13.h,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
ClipOval(
  child: SizedBox(
    width: 50.r,
    height: 50.r,
    child: avatarUrl == null || avatarUrl!.isEmpty
        ? _avatarPlaceholder()
        : avatarIsAsset
            ? Image.asset(
                avatarUrl!,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    _avatarPlaceholder(),
              )
            : Image.network(
                avatarUrl!,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    _avatarPlaceholder(),
              ),
  ),
),

          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 13.sp,
                    ),
                    children: [
                      TextSpan(
                        text: name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextSpan(text: ' $post'),
                    ],
                  ),
                ),
                SizedBox(height: 3.h),
                Text(
                  description,
                  style: TextStyle(
                    color: Colors.blueGrey.shade700,
                    fontSize: 12.sp,
                  ),
                ),
                SizedBox(height: 5.h),
                Text(
                  time,
                  style: TextStyle(
                    color: fbPrimary,
                    fontSize: 11.sp,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.more_horiz,
            color: Colors.blueGrey.shade600,
          ),
        ],
      ),
    );
  }
  
  Widget _avatarPlaceholder() {
    return Container(
      color: fbLightPrimary,
      child: Icon(
        Icons.person,
        size: 27.sp,
        color: Colors.white,
      ),
    );
  }
}