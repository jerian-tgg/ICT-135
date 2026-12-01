import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'profile_screen.dart';

class WatchScreen extends StatefulWidget {
  const WatchScreen({super.key});

  @override
  State<WatchScreen> createState() => _WatchScreenState();
}

class _WatchScreenState extends State<WatchScreen> {
  final _chips = const ['For You', 'Live', 'Gaming', 'Reels', 'Following'];
  String _selected = 'For You';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(
          'Video',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfileScreen()),
              );
            },
          ),
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        ],
      ),
      body: ListView(
        children: [
          Container(
            color: AppColors.cardWhite,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _chips.map((label) {
                  final active = _selected == label;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(label),
                      selected: active,
                      showCheckmark: false,
                      selectedColor: AppColors.unreadBlue,
                      backgroundColor: AppColors.buttonGray,
                      side: BorderSide.none,
                      onSelected: (_) => setState(() => _selected = label),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(height: 8),

          // Video Cards (copy-paste _videoCard to add more)
          _videoCard(
            pageName: 'Design Daily',
            initials: 'DD',
            color: Colors.blue,
            time: '2h',
            title: 'Simple Flutter UI Tips for Beginners',
            duration: '08:24',
            stats: '1.2K likes · 84 comments · 32K views',
          ),
          _videoCard(
            pageName: 'Street Food Live',
            initials: 'SF',
            color: Colors.red,
            time: 'Live',
            title: 'Making Fresh Ramen Noodles',
            duration: 'LIVE',
            stats: '2.8K likes · 410 comments · 6K watching',
          ),
        ],
      ),
    );
  }

  Widget _videoCard({
    required String pageName,
    required String initials,
    required Color color,
    required String time,
    required String title,
    required String duration,
    required String stats,
  }) {
    return Container(
      color: AppColors.cardWhite,
      margin: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            dense: true,
            leading: CircleAvatar(
              backgroundColor: color,
              child: Text(initials, style: const TextStyle(color: Colors.white)),
            ),
            title: Text(pageName, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(time),
            trailing: const Icon(Icons.more_horiz),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
            child: Text(title),
          ),
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Container(
              color: Colors.black87,
              child: Stack(
                children: [
                  const Center(
                    child: CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.black54,
                      child: Icon(Icons.play_arrow, color: Colors.white, size: 36),
                    ),
                  ),
                  Positioned(
                    right: 10,
                    bottom: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: duration == 'LIVE' ? Colors.red : Colors.black54,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        duration,
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            child: Text(stats, style: const TextStyle(color: AppColors.secondaryText, fontSize: 13)),
          ),
          const Divider(height: 1),
          Row(
            children: [
              _action(Icons.thumb_up_outlined, 'Like'),
              _action(Icons.comment_outlined, 'Comment'),
              _action(Icons.share_outlined, 'Share'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _action(IconData icon, String label) {
    return Expanded(
      child: TextButton.icon(
        onPressed: () {},
        icon: Icon(icon, size: 18, color: AppColors.secondaryText),
        label: Text(label, style: const TextStyle(color: AppColors.secondaryText)),
      ),
    );
  }
}
