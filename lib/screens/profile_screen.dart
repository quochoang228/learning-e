import 'package:flutter/material.dart';
import '../widgets/avatar_widget.dart';
import '../widgets/badge_widget.dart';
import '../app_theme.dart';
import '../models/user_progress.dart';
import '../models/user_progress_repository.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  UserProgress? _progress;

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final progress = await UserProgressRepository.load();
    setState(() {
      _progress = progress;
    });
  }

  @override
  Widget build(BuildContext context) {
    final progress = _progress;
    if (progress == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final String username = 'Người học Đức ngầu';
    final int streak = progress.streak;
    final int score = progress.score;
    final int level = progress.level;
    final List<Map<String, String>> badges = [
      if (progress.badges.contains('badge_1000'))
        {'asset': 'assets/images/badge_star.png', 'label': '1000 điểm'},
      if (progress.badges.contains('badge_streak7'))
        {'asset': 'assets/images/badge_star.png', 'label': 'Streak 7 ngày'},
      {'asset': 'assets/images/badge_star.png', 'label': 'Level $level'},
    ];
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Hồ sơ cá nhân',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF7C4DFF), Color(0xFF00BFA5), Color(0xFFF3F6FD)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 48),
              Hero(
                tag: 'avatar',
                child: AvatarWidget(
                  asset: 'assets/images/avatar1.png',
                  size: 100,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                username,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primary,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.local_fire_department,
                    color: Colors.orange,
                    size: 28,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Streak: $streak ngày',
                    style: const TextStyle(fontSize: 18, color: Colors.black87),
                  ),
                  const SizedBox(width: 16),
                  Icon(Icons.star, color: Colors.amber, size: 28),
                  const SizedBox(width: 4),
                  Text(
                    'Level: $level',
                    style: const TextStyle(fontSize: 18, color: Colors.black87),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Card(
                color: Colors.white.withOpacity(0.95),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                elevation: 8,
                margin: const EdgeInsets.symmetric(horizontal: 32, vertical: 8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                    horizontal: 32,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.emoji_events,
                        color: AppTheme.primary,
                        size: 32,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Điểm số: $score',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'Danh hiệu đã đạt',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.secondary,
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 90,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  itemCount: badges.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 18),
                  itemBuilder: (context, idx) {
                    final badge = badges[idx];
                    return BadgeWidget(
                      asset: badge['asset']!,
                      label: badge['label']!,
                      size: 64,
                    );
                  },
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(bottom: 32),
                child: ElevatedButton.icon(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Quay lại'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    minimumSize: const Size(160, 48),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
