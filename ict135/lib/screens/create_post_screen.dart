import 'package:flutter/material.dart';
import '../services/app_state.dart';
import '../theme/app_colors.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final TextEditingController _captionController = TextEditingController();
  String _audience = 'Public';
  String? _feeling;
  String? _location;
  String? _taggedFriend;
  Color? _photoColor;

  @override
  void dispose() {
    _captionController.dispose();
    super.dispose();
  }

  void _pickAudience() {
    final options = [
      ('Public', Icons.public),
      ('Friends', Icons.people),
      ('Only me', Icons.lock),
    ];
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: options.map((item) {
              final (label, icon) = item;
              return ListTile(
                leading: Icon(icon, color: AppColors.primaryBlue),
                title: Text(label),
                trailing: _audience == label
                    ? const Icon(Icons.check, color: AppColors.primaryBlue)
                    : null,
                onTap: () {
                  setState(() => _audience = label);
                  Navigator.pop(ctx);
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }

  void _pickPhotoColor() {
    final swatches = <Color>[
      Colors.lightBlue.shade100,
      Colors.green.shade100,
      Colors.amber.shade100,
      Colors.pink.shade100,
      Colors.deepPurple.shade100,
    ];
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Attach a Photo Preview',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: swatches.map((color) {
                    return GestureDetector(
                      onTap: () {
                        setState(() => _photoColor = color);
                        Navigator.pop(ctx);
                      },
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: _photoColor == color
                                ? AppColors.primaryBlue
                                : AppColors.divider,
                            width: _photoColor == color ? 2.5 : 1,
                          ),
                        ),
                        child: const Icon(
                          Icons.photo,
                          color: AppColors.secondaryText,
                        ),
                      ),
                    );
                  }).toList(),
                ),
                if (_photoColor != null) ...[
                  const SizedBox(height: 12),
                  Center(
                    child: TextButton(
                      onPressed: () {
                        setState(() => _photoColor = null);
                        Navigator.pop(ctx);
                      },
                      child: const Text('Remove photo'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  void _pickTaggedFriend() {
    final friends = AppState.instance.friends;
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Padding(
                padding: EdgeInsets.all(14),
                child: Text(
                  'Tag a Friend',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              ...friends.map(
                (f) => ListTile(
                  leading: CircleAvatar(
                    backgroundColor: f.color,
                    child: Text(
                      f.initials,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  title: Text(f.name),
                  trailing: _taggedFriend == f.name
                      ? const Icon(Icons.check, color: AppColors.primaryBlue)
                      : null,
                  onTap: () {
                    setState(() => _taggedFriend = f.name);
                    Navigator.pop(ctx);
                  },
                ),
              ),
              if (_taggedFriend != null)
                TextButton(
                  onPressed: () {
                    setState(() => _taggedFriend = null);
                    Navigator.pop(ctx);
                  },
                  child: const Text('Clear tag'),
                ),
            ],
          ),
        );
      },
    );
  }

  void _pickFeeling() {
    const feelings = [
      'happy 😊',
      'excited 🎉',
      'grateful 🙏',
      'relaxed ☕',
      'motivated 💪',
    ];
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Padding(
                padding: EdgeInsets.all(14),
                child: Text(
                  'How are you feeling?',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              ...feelings.map(
                (f) => ListTile(
                  title: Text('Feeling $f'),
                  trailing: _feeling == f
                      ? const Icon(Icons.check, color: AppColors.primaryBlue)
                      : null,
                  onTap: () {
                    setState(() => _feeling = f);
                    Navigator.pop(ctx);
                  },
                ),
              ),
              if (_feeling != null)
                TextButton(
                  onPressed: () {
                    setState(() => _feeling = null);
                    Navigator.pop(ctx);
                  },
                  child: const Text('Clear feeling'),
                ),
            ],
          ),
        );
      },
    );
  }

  void _pickLocation() {
    const locations = [
      'San Francisco, CA',
      'Campus Library',
      'Downtown Coffee Shop',
      'Golden Gate Park',
    ];
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Padding(
                padding: EdgeInsets.all(14),
                child: Text(
                  'Check In',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              ...locations.map(
                (loc) => ListTile(
                  leading: const Icon(Icons.location_on, color: Colors.redAccent),
                  title: Text(loc),
                  trailing: _location == loc
                      ? const Icon(Icons.check, color: AppColors.primaryBlue)
                      : null,
                  onTap: () {
                    setState(() => _location = loc);
                    Navigator.pop(ctx);
                  },
                ),
              ),
              if (_location != null)
                TextButton(
                  onPressed: () {
                    setState(() => _location = null);
                    Navigator.pop(ctx);
                  },
                  child: const Text('Clear location'),
                ),
            ],
          ),
        );
      },
    );
  }

  void _publishPost() {
    final text = _captionController.text.trim();
    if (text.isEmpty &&
        _photoColor == null &&
        _feeling == null &&
        _location == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Write something or attach a photo before posting.'),
        ),
      );
      return;
    }

    AppState.instance.addPost(
      caption: text,
      audience: _audience,
      feeling: _feeling,
      location: _location,
      taggedFriend: _taggedFriend,
      photoColor: _photoColor,
    );

    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Post published!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppState.instance;
    final audienceIcon = _audience == 'Friends'
        ? Icons.people
        : _audience == 'Only me'
            ? Icons.lock
            : Icons.public;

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
              onPressed: _publishPost,
              child: const Text('POST'),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          const Divider(height: 1),
          ListTile(
            leading: CircleAvatar(
              backgroundColor: AppColors.primaryBlue,
              child: Text(
                appState.currentUserInitials,
                style: const TextStyle(color: Colors.white),
              ),
            ),
            title: Text(
              appState.currentUserName,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Align(
              alignment: Alignment.centerLeft,
              child: GestureDetector(
                onTap: _pickAudience,
                child: Container(
                  margin: const EdgeInsets.only(top: 4),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.unreadBlue,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(audienceIcon, size: 14, color: AppColors.primaryBlue),
                      const SizedBox(width: 4),
                      Text(
                        _audience,
                        style: const TextStyle(
                          color: AppColors.primaryBlue,
                          fontSize: 12,
                        ),
                      ),
                      const Icon(
                        Icons.arrow_drop_down,
                        size: 16,
                        color: AppColors.primaryBlue,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (_feeling != null || _taggedFriend != null || _location != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  if (_feeling != null)
                    InputChip(
                      label: Text('Feeling $_feeling'),
                      deleteIcon: const Icon(Icons.cancel, size: 16),
                      onDeleted: () => setState(() => _feeling = null),
                    ),
                  if (_taggedFriend != null)
                    InputChip(
                      label: Text('With $_taggedFriend'),
                      deleteIcon: const Icon(Icons.cancel, size: 16),
                      onDeleted: () => setState(() => _taggedFriend = null),
                    ),
                  if (_location != null)
                    InputChip(
                      label: Text('At $_location'),
                      deleteIcon: const Icon(Icons.cancel, size: 16),
                      onDeleted: () => setState(() => _location = null),
                    ),
                ],
              ),
            ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: _captionController,
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                decoration: const InputDecoration(
                  hintText: "What's on your mind?",
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
          if (_photoColor != null)
            Container(
              height: 110,
              margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              decoration: BoxDecoration(
                color: _photoColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Stack(
                children: [
                  const Center(
                    child: Icon(
                      Icons.photo,
                      size: 38,
                      color: AppColors.secondaryText,
                    ),
                  ),
                  Positioned(
                    top: 6,
                    right: 6,
                    child: GestureDetector(
                      onTap: () => setState(() => _photoColor = null),
                      child: const CircleAvatar(
                        radius: 13,
                        backgroundColor: Colors.black54,
                        child: Icon(
                          Icons.cancel,
                          size: 16,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          const Divider(height: 1),
          _optionRow(
            Icons.photo_library,
            Colors.green,
            'Photo/Video',
            _pickPhotoColor,
          ),
          _optionRow(
            Icons.person_add,
            AppColors.primaryBlue,
            'Tag people',
            _pickTaggedFriend,
          ),
          _optionRow(
            Icons.emoji_emotions_outlined,
            Colors.amber,
            'Feeling/Activity',
            _pickFeeling,
          ),
          _optionRow(
            Icons.location_on,
            Colors.redAccent,
            'Check in',
            _pickLocation,
          ),
          _optionRow(
            Icons.videocam,
            Colors.pink,
            'Live video',
            () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Live video streaming is unavailable in demo mode.'),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _optionRow(
    IconData icon,
    Color color,
    String label,
    VoidCallback onTap,
  ) {
    return ListTile(
      dense: true,
      leading: Icon(icon, color: color),
      title: Text(label),
      onTap: onTap,
    );
  }
}
