import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class CreatePostScreen extends StatelessWidget {
  const CreatePostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cardWhite,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Create post'),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
              ),
              onPressed: () => Navigator.pop(context),
              child: const Text('POST'),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          const Divider(height: 1),
          ListTile(
            leading: const CircleAvatar(
              backgroundColor: AppColors.primaryBlue,
              child: Text('AR', style: TextStyle(color: Colors.white)),
            ),
            title: const Text(
              'Alex Rivera',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Align(
              alignment: Alignment.centerLeft,
              child: Container(
                margin: const EdgeInsets.only(top: 4),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.unreadBlue,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.public, size: 14, color: AppColors.primaryBlue),
                    SizedBox(width: 4),
                    Text(
                      'Public',
                      style: TextStyle(color: AppColors.primaryBlue, fontSize: 12),
                    ),
                    Icon(Icons.arrow_drop_down, size: 16, color: AppColors.primaryBlue),
                  ],
                ),
              ),
            ),
          ),
          const Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                decoration: InputDecoration(
                  hintText: "What's on your mind?",
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
          const Divider(height: 1),
          _optionRow(Icons.photo_library, Colors.green, 'Photo/Video'),
          _optionRow(Icons.person_add, AppColors.primaryBlue, 'Tag people'),
          _optionRow(Icons.emoji_emotions_outlined, Colors.amber, 'Feeling/Activity'),
          _optionRow(Icons.location_on, Colors.redAccent, 'Check in'),
          _optionRow(Icons.videocam, Colors.pink, 'Live video'),
        ],
      ),
    );
  }

  Widget _optionRow(IconData icon, Color color, String label) {
    return ListTile(
      dense: true,
      leading: Icon(icon, color: color),
      title: Text(label),
      onTap: () {},
    );
  }
}
