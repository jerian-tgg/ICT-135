import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'create_post_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Alex Rivera')),
      body: ListView(
        children: [
          Container(
            color: AppColors.cardWhite,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Cover Photo + Overlapping Avatar
                SizedBox(
                  height: 220,
                  child: Stack(
                    children: [
                      Container(
                        height: 165,
                        width: double.infinity,
                        color: Colors.blue.shade200,
                        alignment: Alignment.bottomRight,
                        padding: const EdgeInsets.all(10),
                        child: const CircleAvatar(
                          radius: 16,
                          backgroundColor: AppColors.cardWhite,
                          child: Icon(Icons.camera_alt, size: 16, color: AppColors.primaryText),
                        ),
                      ),
                      const Positioned(
                        left: 16,
                        bottom: 0,
                        child: Stack(
                          children: [
                            CircleAvatar(
                              radius: 56,
                              backgroundColor: AppColors.cardWhite,
                              child: CircleAvatar(
                                radius: 52,
                                backgroundColor: AppColors.primaryBlue,
                                child: Text(
                                  'AR',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              right: 2,
                              bottom: 2,
                              child: CircleAvatar(
                                radius: 16,
                                backgroundColor: AppColors.buttonGray,
                                child: Icon(
                                  Icons.camera_alt,
                                  size: 16,
                                  color: AppColors.primaryText,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Alex Rivera',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Flutter Developer · Coffee & Hiking',
                        style: TextStyle(color: AppColors.secondaryText),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: FilledButton(
                              style: FilledButton.styleFrom(
                                backgroundColor: AppColors.primaryBlue,
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const CreatePostScreen(),
                                  ),
                                );
                              },
                              child: const Text('+ Add to story'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: FilledButton(
                              style: FilledButton.styleFrom(
                                backgroundColor: AppColors.buttonGray,
                                foregroundColor: AppColors.primaryText,
                              ),
                              onPressed: () {},
                              child: const Text('Edit profile'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const Divider(height: 1),

                // Details Section
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Details', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                      SizedBox(height: 8),
                      _DetailItem(Icons.home, 'Lives in San Francisco, CA'),
                      _DetailItem(Icons.work, 'Worked at PixelCraft'),
                      _DetailItem(Icons.people, 'Followed by 1,240 people'),
                    ],
                  ),
                ),

                const Divider(height: 1),

                // Friends Grid (copy-paste _friendBox to add more)
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Friends',
                        style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      GridView.count(
                        crossAxisCount: 3,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        childAspectRatio: 0.8,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        children: [
                          _friendBox('Maya Lin', 'ML', Colors.indigo),
                          _friendBox('Daniel Brooks', 'DB', Colors.teal),
                          _friendBox('Sophia Patel', 'SP', Colors.pink),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // User Posts (copy-paste _profilePost to add more)
          _profilePost(
            time: '3h',
            caption: 'Morning trail run done before 8 AM!',
            likes: '32',
          ),
          _profilePost(
            time: '2d',
            caption: 'New minimal desk setup for the semester.',
            likes: '48',
          ),
        ],
      ),
    );
  }

  Widget _friendBox(String name, String initials, Color color) {
    return Column(
      children: [
        Expanded(
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(8),
            ),
            alignment: Alignment.center,
            child: Text(
              initials,
              style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  Widget _profilePost({
    required String time,
    required String caption,
    required String likes,
  }) {
    return Container(
      color: AppColors.cardWhite,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            dense: true,
            leading: const CircleAvatar(
              backgroundColor: AppColors.primaryBlue,
              child: Text('AR', style: TextStyle(color: Colors.white)),
            ),
            title: const Text('Alex Rivera', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('$time · Public', style: const TextStyle(fontSize: 12)),
            trailing: const Icon(Icons.more_horiz),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
            child: Text(caption),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            child: Text('$likes likes', style: const TextStyle(color: AppColors.secondaryText, fontSize: 13)),
          ),
          const Divider(height: 1),
          Row(
            children: [
              Expanded(
                child: TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.thumb_up_outlined, size: 18, color: AppColors.secondaryText),
                  label: const Text('Like', style: TextStyle(color: AppColors.secondaryText)),
                ),
              ),
              Expanded(
                child: TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.comment_outlined, size: 18, color: AppColors.secondaryText),
                  label: const Text('Comment', style: TextStyle(color: AppColors.secondaryText)),
                ),
              ),
              Expanded(
                child: TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.share_outlined, size: 18, color: AppColors.secondaryText),
                  label: const Text('Share', style: TextStyle(color: AppColors.secondaryText)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DetailItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _DetailItem(this.icon, this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.secondaryText),
          const SizedBox(width: 10),
          Text(text),
        ],
      ),
    );
  }
}
