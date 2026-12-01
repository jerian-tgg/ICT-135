import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cardWhite,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(
          'Notifications',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        ],
      ),
      body: ListView(
        children: [
          // New Notifications (copy-paste _notificationTile to add more)
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 6),
            child: Text('New', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          ),
          _notificationTile(
            name: 'Maya Lin',
            initials: 'ML',
            color: Colors.indigo,
            text: 'commented on your photo.',
            time: '10m',
            badgeIcon: Icons.comment,
            badgeColor: AppColors.onlineGreen,
            isUnread: true,
          ),
          _notificationTile(
            name: 'Daniel Brooks',
            initials: 'DB',
            color: Colors.teal,
            text: 'liked your post.',
            time: '45m',
            badgeIcon: Icons.thumb_up,
            badgeColor: AppColors.primaryBlue,
            isUnread: true,
          ),

          // Earlier Notifications (copy-paste _notificationTile to add more)
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 6),
            child: Text('Earlier', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          ),
          _notificationTile(
            name: 'Sophia Patel',
            initials: 'SP',
            color: Colors.pink,
            text: 'sent you a friend request.',
            time: '1d',
            badgeIcon: Icons.person_add,
            badgeColor: AppColors.primaryBlue,
            isUnread: false,
          ),
        ],
      ),
    );
  }

  Widget _notificationTile({
    required String name,
    required String initials,
    required Color color,
    required String text,
    required String time,
    required IconData badgeIcon,
    required Color badgeColor,
    required bool isUnread,
  }) {
    return Container(
      color: isUnread ? AppColors.unreadBlue : AppColors.cardWhite,
      child: ListTile(
        leading: Stack(
          clipBehavior: Clip.none,
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: color,
              child: Text(initials, style: const TextStyle(color: Colors.white)),
            ),
            Positioned(
              right: -2,
              bottom: -2,
              child: CircleAvatar(
                radius: 11,
                backgroundColor: badgeColor,
                child: Icon(badgeIcon, size: 12, color: Colors.white),
              ),
            ),
          ],
        ),
        title: RichText(
          text: TextSpan(
            style: const TextStyle(color: AppColors.primaryText, fontSize: 14),
            children: [
              TextSpan(text: '$name ', style: const TextStyle(fontWeight: FontWeight.bold)),
              TextSpan(text: text),
            ],
          ),
        ),
        subtitle: Text(time, style: const TextStyle(color: AppColors.secondaryText, fontSize: 12)),
        trailing: const Icon(Icons.more_horiz, color: AppColors.secondaryText),
      ),
    );
  }
}
