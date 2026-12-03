import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

// One notification row: an icon, a name, what was posted, and a short
// description.
//
// NOTE: Flutter already has a class called `Notification`. That is why
// notification_screen.dart imports this file with a prefix
// (`as notif`) and uses `notif.Notification`.

class Notification extends StatelessWidget {
  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
  });

  final String name;
  final String post;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15.w),
      child: Row(
        children: [
          Icon(Icons.person, size: 50.sp, color: AppColors.facebookBlue),
          SizedBox(width: 10.w),
          // Expanded lets long descriptions wrap instead of overflowing
          // (the PDF used a Spacer, which can overflow on long text).
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // CustomText already applies .sp to fontSize, so we pass
                // plain numbers here (not ScreenUtil().setSp) to avoid
                // scaling the text twice.
                CustomText(
                  text: name,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(text: 'Posted: $post', fontSize: 13),
                CustomText(
                  text: description,
                  fontSize: 12,
                  color: AppColors.grey,
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz, color: AppColors.grey),
        ],
      ),
    );
  }
}
