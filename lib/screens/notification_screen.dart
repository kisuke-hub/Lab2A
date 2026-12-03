import 'package:flutter/material.dart';
import '../constants.dart';
import '../widgets/notification.dart' as notif;

// The Notifications tab: a scrollable list of 20 notifications.

// One item of data. Keeping the data in a list (instead of writing 20
// widgets by hand) is what makes the screen dynamic.
class NotificationItem {
  const NotificationItem({
    required this.name,
    required this.post,
    required this.description,
  });

  final String name;
  final String post;
  final String description;
}

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // GENERAL ENHANCEMENT: 20 notifications.
  final List<NotificationItem> _notifications = const [
    NotificationItem(
      name: 'Daniel Estabillo',
      post: 'Nap pic',
      description: 'liked your post.',
    ),
    NotificationItem(
      name: 'Dave Contado',
      post: 'Dog meme',
      description: 'commented: "HAHAHA same".',
    ),
    NotificationItem(
      name: 'Jacho Aberin',
      post: 'Alien meme',
      description: 'shared your post.',
    ),
    NotificationItem(
      name: 'Si Charley Lang',
      post: 'Study update',
      description: 'liked your post.',
    ),
    NotificationItem(
      name: 'Daniel Dump',
      post: 'Photo',
      description: 'tagged you in a post.',
    ),
    NotificationItem(
      name: 'Daniel Kulot Lang',
      post: 'Lab 2A',
      description: 'commented: "Send code pls".',
    ),
    NotificationItem(
      name: 'Daniel Trippings Lang',
      post: 'Group chat',
      description: 'mentioned you in a comment.',
    ),
    NotificationItem(
      name: 'Ex Ko',
      post: 'Profile photo',
      description: 'liked your profile photo.',
    ),
    NotificationItem(
      name: 'brrtbrrt patapim',
      post: 'Meme',
      description: 'reacted to your post.',
    ),
    NotificationItem(
      name: 'Ako si Dogie',
      post: 'Story',
      description: 'viewed your story.',
    ),
    NotificationItem(
      name: 'Manny Pacute',
      post: 'Flutter tips',
      description: 'shared your post.',
    ),
    NotificationItem(
      name: 'Suntukan QC AREA',
      post: 'Weekend plans',
      description: 'commented: "Count me in!".',
    ),
    NotificationItem(
      name: 'Mark Zuckonthis',
      post: 'Late night',
      description: 'liked your post.',
    ),
    NotificationItem(
      name: 'Logan Paul',
      post: 'Throwback',
      description: 'tagged you in a photo.',
    ),
    NotificationItem(
      name: 'Eminem',
      post: 'Quiz result',
      description: 'commented: "Congrats!".',
    ),
    NotificationItem(
      name: 'Daniel Kulot and Bul',
      post: 'Coffee run',
      description: 'reacted to your post.',
    ),
    NotificationItem(
      name: 'H2Lo',
      post: 'Project demo',
      description: 'liked your post.',
    ),
    NotificationItem(
      name: 'Renelong',
      post: 'Birthday',
      description: 'wrote on your timeline.',
    ),
    NotificationItem(
      name: 'Ch4knok',
      post: 'Gaming night',
      description: 'invited you to an event.',
    ),
    NotificationItem(
      name: 'Imburnal',
      post: 'Cat photo',
      description: 'shared your post.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      // STEP 6: ListView.separated replaces the Column so the list
      // scrolls, and builds one Notification per item with a Divider
      // between rows (no divider after the last row).
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return notif.Notification(
            name: item.name,
            post: item.post,
            description: item.description,
          );
        },
      ),
    );
  }
}
