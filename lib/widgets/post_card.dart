
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class PostCard extends StatelessWidget {
    final String userName;
  final String postContent;
  final String date;
  final int numLikes;
  final bool hasImage;
  final String? imageUrl;
  final String? avatarUrl;
  final bool imageIsAsset;
  final bool avatarIsAsset;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numLikes,
    this.hasImage = false,
    this.imageUrl,
    this.avatarUrl,
    this.imageIsAsset = false,
    this.avatarIsAsset = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 7.h, horizontal: 10.w),
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User profile
          Row(
            children: [
             ClipOval(
  child: SizedBox(
    width: 44.r,
    height: 44.r,
    child: avatarUrl == null || avatarUrl!.isEmpty
        ? Container(
            color: fbLightPrimary,
            child: const Icon(Icons.person, color: Colors.white),
          )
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
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: userName,
                      fontSize: 15.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    CustomText(
                      text: date,
                      fontSize: 12.sp,
                      color: Colors.grey,
                    ),
                  ],
                ),
              ),
              Icon(Icons.more_horiz, color: Colors.grey.shade700),
            ],
          ),

          SizedBox(height: 15.h),

          // Post content
          CustomText(
            text: postContent,
            fontSize: 14.sp,
            color: Colors.black,
          ),

         
          // Post image or placeholder
          if (hasImage) ...[
            SizedBox(height: 12.h),
            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: imageUrl == null || imageUrl!.isEmpty
                  ? _imagePlaceholder()
                  : imageIsAsset
                      ? Image.asset(
                          imageUrl!,
                          width: double.infinity,
                          height: 200.h,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              _imagePlaceholder(),
                        )
                      : Image.network(
                          imageUrl!,
                          width: double.infinity,
                          height: 200.h,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              _imagePlaceholder(),
                        ),
            ),
          ],


          SizedBox(height: 12.h),

          // Like count
          Row(
            children: [
              const Icon(Icons.thumb_up, color: fbPrimary, size: 17),
              SizedBox(width: 6.w),
              CustomText(
                text: '$numLikes',
                fontSize: 12.sp,
                color: Colors.grey,
              ),
              const Spacer(),
              CustomText(
                text: 'View comments',
                fontSize: 12.sp,
                color: Colors.grey,
              ),
            ],
          ),

          const Divider(height: 22),

          // Post actions
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _actionButton(Icons.thumb_up_alt_outlined, 'Like'),
              _actionButton(Icons.comment_outlined, 'Comment'),
              _actionButton(Icons.share_outlined, 'Share'),
            ],
          ),

          const Divider(height: 22),

          // Comment input
          Row(
            children: [
              CircleAvatar(
                radius: 16.r,
                backgroundColor: fbLightPrimary,
                child: const Icon(
                  Icons.person,
                  size: 18,
                  color: Colors.white,
                ),
              ),
              SizedBox(width: 9.w),
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 13.w,
                    vertical: 10.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: CustomText(
                    text: 'Write a comment...',
                    fontSize: 12.sp,
                    color: Colors.grey,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

Widget _avatarPlaceholder() {
  return Container(
    color: fbLightPrimary,
    child: const Icon(Icons.person, color: Colors.white),
  );
}
  Widget _imagePlaceholder() {
    return Container(
      width: double.infinity,
      height: 200.h,
      color: Colors.grey.shade100,
      child: Center(
        child: SizedBox(
          width: 75.w,
          height: 75.h,
          child: CustomPaint(
            painter: PlaceholderPainter(),
          ),
        ),
      ),
    );
  }

  Widget _actionButton(IconData icon, String label) {
    return TextButton.icon(
      onPressed: () {},
      icon: Icon(icon, color: fbDarkPrimary, size: 18),
      label: CustomText(
        text: label,
        fontSize: 12.sp,
        color: fbDarkPrimary,
      ),
    );
  }
}

class PlaceholderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey.shade400
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    canvas.drawRect(
      Rect.fromLTWH(5, 5, size.width - 10, size.height - 10),
      paint,
    );

    canvas.drawLine(
      Offset(5, 5),
      Offset(size.width - 5, size.height - 5),
      paint,
    );

    canvas.drawLine(
      Offset(size.width - 5, 5),
      Offset(5, size.height - 5),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
