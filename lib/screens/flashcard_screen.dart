import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../models/german_word.dart';
import '../widgets/avatar_widget.dart';
import '../widgets/badge_widget.dart';
import '../app_theme.dart';
import '../models/user_progress.dart';
import '../models/user_progress_repository.dart';

class FlashcardScreen extends StatefulWidget {
  final List<GermanWord> words;
  const FlashcardScreen({super.key, required this.words});

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen>
    with SingleTickerProviderStateMixin {
  int _current = 0;
  bool _showBack = false;
  late final FlutterTts _tts;
  late final AnimationController _controller;
  late final Animation<double> _flipAnim;

  @override
  void initState() {
    super.initState();
    _tts = FlutterTts();
    _tts.setLanguage('de-DE');
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _flipAnim = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _tts.stop();
    _controller.dispose();
    super.dispose();
  }

  void _nextCard() async {
    setState(() {
      _current = (_current + 1) % widget.words.length;
      _showBack = false;
      _controller.reverse();
    });
    // Nếu quay lại từ đầu (học hết 1 vòng), tăng streak, điểm
    if (_current == 0) {
      final progress = await UserProgressRepository.load();
      int newScore = progress.score + widget.words.length;
      int newStreak = progress.streak + 1;
      int newLevel = progress.level;
      List<String> newBadges = List<String>.from(progress.badges);
      if (newScore >= 1000 && !newBadges.contains('badge_1000')) {
        newBadges.add('badge_1000');
      }
      if (newStreak >= 7 && !newBadges.contains('badge_streak7')) {
        newBadges.add('badge_streak7');
      }
      if (newScore ~/ 500 > progress.level - 1) {
        newLevel = (newScore ~/ 500) + 1;
      }
      await UserProgressRepository.save(
        UserProgress(
          score: newScore,
          streak: newStreak,
          level: newLevel,
          badges: newBadges,
        ),
      );
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Chúc mừng! Bạn đã hoàn thành 1 vòng flashcard.'),
        ),
      );
    }
  }

  void _prevCard() {
    setState(() {
      _current = (_current - 1 + widget.words.length) % widget.words.length;
      _showBack = false;
      _controller.reverse();
    });
  }

  void _flipCard() {
    setState(() {
      _showBack = !_showBack;
      if (_showBack) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  Future<void> _speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    final word = widget.words[_current];
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          children: [
            Hero(
              tag: 'avatar',
              child: AvatarWidget(asset: 'assets/images/avatar1.png', size: 40),
            ),
            const SizedBox(width: 12),
            const Text(
              'Flashcard',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            // const Spacer(),
            // BadgeWidget(
            //   asset: 'assets/images/badge_star.png',
            //   label: 'Flashcard',
            //   size: 32,
            // ),
          ],
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF7C4DFF), Color(0xFF00BFA5), Color(0xFFF3F6FD)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Từ số ${_current + 1}/${widget.words.length}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              GestureDetector(
                onTap: _flipCard,
                child: AnimatedBuilder(
                  animation: _flipAnim,
                  builder: (context, child) {
                    final isBack = _flipAnim.value > 0.5;
                    final angle = _flipAnim.value * 3.1416;
                    return Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.001)
                        ..rotateY(angle),
                      child: Container(
                        width: 340,
                        height: 240,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.97),
                          borderRadius: BorderRadius.circular(28),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.13),
                              blurRadius: 18,
                              offset: const Offset(0, 8),
                            ),
                          ],
                          border: Border.all(
                            color: isBack
                                ? AppTheme.secondary
                                : AppTheme.primary,
                            width: 3,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: isBack
                            ? Transform(
                                alignment: Alignment.center,
                                transform: Matrix4.identity()..rotateY(3.1416),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      word.pronunciation,
                                      style: const TextStyle(
                                        fontSize: 28,
                                        color: AppTheme.primary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    if (word.meaningVi != null &&
                                        word.meaningVi!.isNotEmpty)
                                      Text(
                                        word.meaningVi!,
                                        style: const TextStyle(
                                          fontSize: 20,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    const SizedBox(height: 16),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.volume_up,
                                        color: AppTheme.primary,
                                        size: 32,
                                      ),
                                      onPressed: () => _speak(word.word),
                                      tooltip: 'Nghe phát âm',
                                    ),
                                  ],
                                ),
                              )
                            : Text(
                                word.word,
                                style: const TextStyle(
                                  fontSize: 36,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.secondary,
                                ),
                              ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              Text(
                _showBack ? 'Nhấn để xem từ' : 'Nhấn để xem phát âm, nghĩa',
                style: const TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios),
                    onPressed: _prevCard,
                    iconSize: 36,
                    color: AppTheme.primary,
                  ),
                  const SizedBox(width: 32),
                  IconButton(
                    icon: const Icon(Icons.arrow_forward_ios),
                    onPressed: _nextCard,
                    iconSize: 36,
                    color: AppTheme.primary,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
