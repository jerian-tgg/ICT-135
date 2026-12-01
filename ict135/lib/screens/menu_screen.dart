import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'friends_screen.dart';
import 'login_screen.dart';
import 'profile_screen.dart';
import 'watch_screen.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final shortcuts = const [
      (Icons.history, 'Memories', AppColors.primaryBlue),
      (Icons.bookmark, 'Saved', Colors.purple),
      (Icons.groups, 'Groups', AppColors.primaryBlue),
      (Icons.ondemand_video, 'Video', Colors.cyan),
      (Icons.storefront, 'Marketplace', Colors.blue),
      (Icons.people, 'Friends', Colors.indigo),
      (Icons.dynamic_feed, 'Feeds', Colors.green),
      (Icons.event, 'Events', Colors.redAccent),
    ];

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.scaffoldBg,
        title: const Text(
          'Menu',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.settings), onPressed: () {}),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          // Profile Shortcut Card
          Card(
            color: AppColors.cardWhite,
            elevation: 0,
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: AppColors.primaryBlue,
                child: Text('AR', style: TextStyle(color: Colors.white)),
              ),
              title: const Text(
                'Alex Rivera',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: const Text('See your profile'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProfileScreen()),
                );
              },
            ),
          ),
          const SizedBox(height: 12),

          // 2-Column Shortcuts Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: shortcuts.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 2.2,
            ),
            itemBuilder: (_, index) {
              final (icon, label, color) = shortcuts[index];
              return InkWell(
                onTap: () {
                  if (label == 'Video') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const WatchScreen()),
                    );
                  } else if (label == 'Friends') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const FriendsScreen()),
                    );
                  }
                },
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.cardWhite,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(icon, color: color),
                      const SizedBox(height: 4),
                      Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 12),

          // Static Expandable Tiles
          const ExpansionTile(
            leading: Icon(Icons.help_outline),
            title: Text('Help & support'),
            children: [
              ListTile(title: Text('Help Center')),
              ListTile(title: Text('Report a problem')),
            ],
          ),
          const ExpansionTile(
            leading: Icon(Icons.settings_outlined),
            title: Text('Settings & privacy'),
            children: [
              ListTile(title: Text('Settings')),
              ListTile(title: Text('Privacy shortcuts')),
            ],
          ),
          const SizedBox(height: 12),

          // Log Out Button
          SizedBox(
            height: 44,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.buttonGray,
                foregroundColor: AppColors.primaryText,
              ),
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (_) => false,
                );
              },
              child: const Text(
                'Log out',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
