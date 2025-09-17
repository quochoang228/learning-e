import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import '../models/german_word.dart';
import '../models/german_words_repository.dart';
import 'quiz_screen.dart';
import 'flashcard_screen.dart';
import 'listen_quiz_screen.dart';
import '../widgets/avatar_widget.dart';
import '../widgets/badge_widget.dart';
import '../app_theme.dart';
import 'profile_screen.dart';
import 'leaderboard_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<GermanWord>> _wordsFuture;
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _wordsFuture = GermanWordsRepository.loadWords();
    _confettiController = ConfettiController(
      duration: const Duration(seconds: 2),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _confettiController.play();
    });
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          children: [
            GestureDetector(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const ProfileScreen()),
                );
              },
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 1.0, end: 1.1),
                duration: const Duration(seconds: 2),
                curve: Curves.easeInOut,
                builder: (context, scale, child) =>
                    Transform.scale(scale: scale, child: child),
                child: Container(
                  decoration: BoxDecoration(
                    // shape: BoxShape.circle,
                    // boxShadow: [
                    //   BoxShadow(
                    //     color: Colors.amber.withOpacity(0.45),
                    //     blurRadius: 14,
                    //     spreadRadius: 2,
                    //   ),
                    // ],
                  ),
                  child: Hero(
                    tag: 'avatar',
                    child: AvatarWidget(
                      asset: 'assets/images/avatar1.png',
                      size: 44,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            // ShaderMask(
            //   shaderCallback: (rect) => const LinearGradient(
            //     colors: [Color(0xFF7C4DFF), Color(0xFF00BFA5)],
            //   ).createShader(rect),
            //   child: const Text(
            //     'Learn German',
            //     style: TextStyle(
            //       fontWeight: FontWeight.bold,
            //       fontSize: 20,
            //       color: Colors.white,
            //       letterSpacing: 1.1,
            //     ),
            //   ),
            // ),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.person, color: Colors.white, size: 32),
              tooltip: 'Hồ sơ cá nhân',
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const ProfileScreen()),
                );
              },
            ),
            IconButton(
              icon: const Icon(
                Icons.emoji_events,
                color: Colors.white,
                size: 32,
              ),
              tooltip: 'Bảng xếp hạng',
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const LeaderboardScreen()),
                );
              },
            ),
            // TweenAnimationBuilder<double>(
            //   tween: Tween(begin: 1.0, end: 1.15),
            //   duration: const Duration(seconds: 2),
            //   curve: Curves.elasticInOut,
            //   builder: (context, scale, child) =>
            //       Transform.scale(scale: scale, child: child),
            //   child: BadgeWidget(
            //     asset: 'assets/images/badge_star.png',
            //     label: 'Streak',
            //     size: 36,
            //   ),
            // ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF7C4DFF),
                  Color(0xFF00BFA5),
                  Color(0xFFF3F6FD),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.white.withOpacity(0.08), Colors.transparent],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: FutureBuilder<List<GermanWord>>(
                future: _wordsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(child: Text('Error: \\${snapshot.error}'));
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(child: Text('No words found.'));
                  }
                  final words = snapshot.data!;
                  return SafeArea(
                    child: Column(
                      children: [
                        // const SizedBox(height: 32),
                        // TweenAnimationBuilder<double>(
                        //   tween: Tween(begin: 1.0, end: 1.08),
                        //   duration: const Duration(seconds: 2),
                        //   curve: Curves.easeInOut,
                        //   builder: (context, scale, child) =>
                        //       Transform.scale(scale: scale, child: child),
                        //   child: BadgeWidget(
                        //     asset: 'assets/images/badge_star.png',
                        //     label: '100 từ cực khó!',
                        //     size: 56,
                        //   ),
                        // ),
                        const SizedBox(height: 12),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Row(
                            children: [
                              Expanded(
                                child: TweenAnimationBuilder<double>(
                                  tween: Tween(begin: 0.98, end: 1.0),
                                  duration: const Duration(milliseconds: 800),
                                  curve: Curves.easeOutBack,
                                  builder: (context, scale, child) =>
                                      Transform.scale(
                                        scale: scale,
                                        child: child,
                                      ),
                                  child: ElevatedButton.icon(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppTheme.primary,
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(18),
                                      ),
                                      elevation: 6,
                                    ),
                                    icon: const Icon(Icons.quiz, size: 28),
                                    label: const Text(
                                      'Quiz',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    onPressed: () {
                                      Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              QuizScreen(words: words),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: TweenAnimationBuilder<double>(
                                  tween: Tween(begin: 0.98, end: 1.0),
                                  duration: const Duration(milliseconds: 900),
                                  curve: Curves.easeOutBack,
                                  builder: (context, scale, child) =>
                                      Transform.scale(
                                        scale: scale,
                                        child: child,
                                      ),
                                  child: ElevatedButton.icon(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppTheme.secondary,
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(18),
                                      ),
                                      elevation: 6,
                                    ),
                                    icon: const Icon(Icons.style, size: 28),
                                    label: const Text(
                                      'Flashcard',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    onPressed: () {
                                      Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              FlashcardScreen(words: words),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: TweenAnimationBuilder<double>(
                            tween: Tween(begin: 0.98, end: 1.0),
                            duration: const Duration(milliseconds: 1000),
                            curve: Curves.easeOutBack,
                            builder: (context, scale, child) =>
                                Transform.scale(scale: scale, child: child),
                            child: ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppTheme.accent,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(18),
                                ),
                                elevation: 6,
                              ),
                              icon: const Icon(Icons.volume_up, size: 28),
                              label: const Text(
                                'Nghe & chọn',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        ListenQuizScreen(words: words),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        Expanded(
                          child: ListView.builder(
                            itemCount: words.length,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            itemBuilder: (context, index) {
                              final word = words[index];
                              return TweenAnimationBuilder<double>(
                                tween: Tween(begin: 0.96, end: 1.0),
                                duration: Duration(
                                  milliseconds: 600 + index * 20,
                                ),
                                curve: Curves.easeOutBack,
                                builder: (context, scale, child) =>
                                    Transform.scale(scale: scale, child: child),
                                child: Card(
                                  color: Colors.white.withOpacity(0.92),
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 8,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  elevation: 6,
                                  child: ListTile(
                                    leading: AvatarWidget(
                                      asset: 'assets/images/avatar1.png',
                                      size: 36,
                                    ),
                                    title: Text(
                                      word.word,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 20,
                                      ),
                                    ),
                                    subtitle: Text(
                                      word.pronunciation,
                                      style: const TextStyle(fontSize: 16),
                                    ),
                                    trailing: const Icon(
                                      Icons.arrow_forward_ios,
                                      color: Color(0xFF7C4DFF),
                                    ),
                                    onTap: () {
                                      Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              FlashcardScreen(words: [word]),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          // Confetti effect (particle animation)
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              emissionFrequency: 0.12,
              numberOfParticles: 24,
              maxBlastForce: 18,
              minBlastForce: 8,
              gravity: 0.18,
              colors: const [
                Color(0xFF7C4DFF),
                Color(0xFF00BFA5),
                Color(0xFFFFC107),
                Colors.white,
                Colors.pinkAccent,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
