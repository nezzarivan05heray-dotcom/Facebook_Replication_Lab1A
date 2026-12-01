import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';

class NotificationItem extends StatelessWidget {
  const NotificationItem({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    required this.time,
    this.isRead = false,
  });

  final String name;
  final String post;
  final String description;
  final String time;
  final bool isRead;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: isRead ? Colors.white : const Color(0xFFEEF0FF),
      padding: EdgeInsets.symmetric(
        horizontal: 15.w,
        vertical: 13.h,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 25.r,
            backgroundColor: fbLightPrimary,
            child: Icon(
              Icons.person,
              size: 27.sp,
              color: Colors.white,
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
}