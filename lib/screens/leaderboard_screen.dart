import 'package:flutter/material.dart';
import '../widgets/avatar_widget.dart';
import '../widgets/badge_widget.dart';
import '../app_theme.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy data for demo
    final List<Map<String, dynamic>> leaderboard = [
      {
        'name': 'Bạn',
        'score': 1234,
        'avatar': 'assets/images/avatar1.png',
        'badge': 'assets/images/badge_star.png',
        'rank': 1,
      },
      {
        'name': 'Nguyễn Đức',
        'score': 1100,
        'avatar': 'assets/images/avatar1.png',
        'badge': 'assets/images/badge_star.png',
        'rank': 2,
      },
      {
        'name': 'Lê Minh',
        'score': 950,
        'avatar': 'assets/images/avatar1.png',
        'badge': 'assets/images/badge_star.png',
        'rank': 3,
      },
      {
        'name': 'Ngọc Anh',
        'score': 800,
        'avatar': 'assets/images/avatar1.png',
        'badge': 'assets/images/badge_star.png',
        'rank': 4,
      },
    ];
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Bảng xếp hạng',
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
              const Text(
                'Top người học xuất sắc',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primary,
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 8,
                  ),
                  itemCount: leaderboard.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, idx) {
                    final user = leaderboard[idx];
                    return Card(
                      color: Colors.white.withOpacity(idx == 0 ? 1 : 0.93),
                      elevation: idx == 0 ? 10 : 5,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: ListTile(
                        leading: Stack(
                          alignment: Alignment.topRight,
                          children: [
                            AvatarWidget(asset: user['avatar'], size: 48),
                            if (idx == 0)
                              BadgeWidget(
                                asset: user['badge'],
                                label: 'TOP 1',
                                size: 28,
                              ),
                          ],
                        ),
                        title: Text(
                          user['name'],
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: idx == 0 ? 22 : 18,
                            color: idx == 0 ? AppTheme.primary : Colors.black,
                          ),
                        ),
                        subtitle: Text(
                          'Điểm: ${user['score']}',
                          style: const TextStyle(fontSize: 16),
                        ),
                        trailing: CircleAvatar(
                          backgroundColor: idx == 0
                              ? AppTheme.primary
                              : AppTheme.secondary,
                          child: Text(
                            '#${user['rank']}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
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
