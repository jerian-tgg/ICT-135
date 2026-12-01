import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class MessengerScreen extends StatelessWidget {
  const MessengerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cardWhite,
      appBar: AppBar(
        title: const Text(
          'Chats',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.camera_alt), onPressed: () {}),
          IconButton(icon: const Icon(Icons.edit), onPressed: () {}),
        ],
      ),
      body: ListView(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(14),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: AppColors.scaffoldBg,
                contentPadding: EdgeInsets.zero,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // Active Friends Row (copy-paste _activeFriend to add more)
          SizedBox(
            height: 86,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              children: [
                _activeFriend(name: 'Maya', initials: 'ML', color: Colors.indigo),
                const SizedBox(width: 14),
                _activeFriend(name: 'Daniel', initials: 'DB', color: Colors.teal),
              ],
            ),
          ),

          // Chat Threads (copy-paste _chatTile to add more)
          _chatTile(
            name: 'Maya Lin',
            initials: 'ML',
            color: Colors.indigo,
            message: 'See you at coffee later!',
            time: '2m',
            isUnread: true,
          ),
          _chatTile(
            name: 'Daniel Brooks',
            initials: 'DB',
            color: Colors.teal,
            message: 'You: Nice photo!',
            time: '1h',
            isUnread: false,
          ),
        ],
      ),
    );
  }

  Widget _activeFriend({
    required String name,
    required String initials,
    required Color color,
  }) {
    return Column(
      children: [
        Stack(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: color,
              child: Text(initials, style: const TextStyle(color: Colors.white)),
            ),
            const Positioned(
              right: 0,
              bottom: 0,
              child: CircleAvatar(
                radius: 7,
                backgroundColor: AppColors.cardWhite,
                child: CircleAvatar(radius: 5, backgroundColor: AppColors.onlineGreen),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(name, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  Widget _chatTile({
    required String name,
    required String initials,
    required Color color,
    required String message,
    required String time,
    required bool isUnread,
  }) {
    return ListTile(
      leading: CircleAvatar(
        radius: 24,
        backgroundColor: color,
        child: Text(initials, style: const TextStyle(color: Colors.white)),
      ),
      title: Text(
        name,
        style: TextStyle(fontWeight: isUnread ? FontWeight.bold : FontWeight.normal),
      ),
      subtitle: Text(
        '$message · $time',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: isUnread
          ? const CircleAvatar(radius: 5, backgroundColor: AppColors.primaryBlue)
          : const Icon(Icons.check_circle_outline, size: 16, color: AppColors.divider),
    );
  }
}
