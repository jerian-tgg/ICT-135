import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class FriendsScreen extends StatelessWidget {
  const FriendsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cardWhite,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(
          'Friends',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          Row(
            children: [
              _pill('Suggestions'),
              const SizedBox(width: 8),
              _pill('Your friends'),
            ],
          ),
          const SizedBox(height: 14),
          const Divider(height: 1),
          const SizedBox(height: 14),

          // Friend Requests (copy-paste _friendRow to add more)
          const Text(
            'Friend Requests',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          _friendRow(
            name: 'Noah Bennett',
            initials: 'NB',
            color: Colors.cyan,
            subtitle: '12 mutual friends',
            primaryLabel: 'Confirm',
            secondaryLabel: 'Delete',
          ),
          _friendRow(
            name: 'Chloe Ramirez',
            initials: 'CR',
            color: Colors.deepOrange,
            subtitle: '7 mutual friends',
            primaryLabel: 'Confirm',
            secondaryLabel: 'Delete',
          ),

          const Divider(height: 24),

          // People You May Know (copy-paste _friendRow to add more)
          const Text(
            'People You May Know',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          _friendRow(
            name: 'Olivia Foster',
            initials: 'OF',
            color: Colors.purple,
            subtitle: '5 mutual friends',
            primaryLabel: 'Add Friend',
            secondaryLabel: 'Remove',
          ),
          _friendRow(
            name: 'Lucas Wright',
            initials: 'LW',
            color: Colors.blueGrey,
            subtitle: '3 mutual friends',
            primaryLabel: 'Add Friend',
            secondaryLabel: 'Remove',
          ),
        ],
      ),
    );
  }

  Widget _pill(String text) {
    return Chip(
      label: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
      backgroundColor: AppColors.buttonGray,
      side: BorderSide.none,
    );
  }

  Widget _friendRow({
    required String name,
    required String initials,
    required Color color,
    required String subtitle,
    required String primaryLabel,
    required String secondaryLabel,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          CircleAvatar(
            radius: 32,
            backgroundColor: color,
            child: Text(initials, style: const TextStyle(color: Colors.white, fontSize: 18)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Text(subtitle, style: const TextStyle(color: AppColors.secondaryText, fontSize: 13)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton(
                        style: FilledButton.styleFrom(backgroundColor: AppColors.primaryBlue),
                        onPressed: () {},
                        child: Text(primaryLabel),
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
                        child: Text(secondaryLabel),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
