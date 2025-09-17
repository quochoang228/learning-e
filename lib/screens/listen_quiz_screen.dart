import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../models/german_word.dart';
import '../widgets/avatar_widget.dart';
import '../widgets/badge_widget.dart';
import '../app_theme.dart';
import '../models/user_progress.dart';
import '../models/user_progress_repository.dart';

class ListenQuizScreen extends StatefulWidget {
  final List<GermanWord> words;
  const ListenQuizScreen({super.key, required this.words});

  @override
  State<ListenQuizScreen> createState() => _ListenQuizScreenState();
}

class _ListenQuizScreenState extends State<ListenQuizScreen> {
  late List<GermanWord> _quizWords;
  int _current = 0;
  int _score = 0;
  bool _answered = false;
  int? _selectedIndex;
  late List<GermanWord> _options;
  final FlutterTts _tts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _quizWords = List.from(widget.words)..shuffle();
    _loadOptions();
    _initTts();
  }

  Future<void> _initTts() async {
    await _tts.setLanguage('de-DE');
    await _tts.setSpeechRate(0.5);
  }

  void _loadOptions() {
    final correct = _quizWords[_current];
    final all = List<GermanWord>.from(widget.words);
    all.remove(correct);
    all.shuffle();
    _options = [correct, ...all.take(3)].toList()..shuffle();
    _answered = false;
    _selectedIndex = null;
  }

  Future<void> _speak() async {
    await _tts.speak(_quizWords[_current].word);
  }

  void _onSelect(int idx) {
    if (_answered) return;
    setState(() {
      _selectedIndex = idx;
      _answered = true;
      if (_options[idx].word == _quizWords[_current].word) {
        _score++;
      }
    });
  }

  void _next() {
    if (_current < _quizWords.length - 1) {
      setState(() {
        _current++;
        _loadOptions();
      });
    } else {
      _showResult();
    }
  }

  void _showResult() async {
    // Lưu tiến trình
    final progress = await UserProgressRepository.load();
    int newScore = progress.score + _score;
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
    // Hiện thị kết quả
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hoàn thành Quiz!'),
        content: Text(
          'Điểm của bạn: $_score/${_quizWords.length}\nTổng điểm: $newScore\nStreak: $newStreak ngày\nLevel: $newLevel',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              Navigator.of(context).pop();
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final word = _quizWords[_current];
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
              'Nghe & chọn từ',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            // const Spacer(),
            // BadgeWidget(
            //   asset: 'assets/images/badge_star.png',
            //   label: 'Nghe',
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
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Câu hỏi ${_current + 1}/${_quizWords.length}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 500),
                      child: _answered && _selectedIndex != null
                          ? (_options[_selectedIndex!] == word
                                ? Icon(
                                    Icons.emoji_events,
                                    color: Colors.amber.shade700,
                                    size: 32,
                                    key: const ValueKey('correct'),
                                  )
                                : Icon(
                                    Icons.close,
                                    color: Colors.red.shade400,
                                    size: 32,
                                    key: const ValueKey('wrong'),
                                  ))
                          : IconButton(
                              icon: const Icon(
                                Icons.volume_up,
                                color: AppTheme.primary,
                                size: 32,
                              ),
                              onPressed: _speak,
                              tooltip: 'Nghe phát âm',
                            ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 1, end: _answered ? 1.08 : 1),
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.elasticOut,
                  builder: (context, scale, child) =>
                      Transform.scale(scale: scale, child: child),
                  child: Card(
                    color: Colors.white.withOpacity(0.95),
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(28.0),
                      child: Icon(
                        Icons.volume_up,
                        color: AppTheme.primary,
                        size: 48,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                ...List.generate(_options.length, (idx) {
                  final isCorrect = _options[idx].word == word.word;
                  Color? color;
                  if (_answered) {
                    if (idx == _selectedIndex) {
                      color = isCorrect ? AppTheme.correct : AppTheme.error;
                    } else if (isCorrect) {
                      color = AppTheme.correct.withOpacity(0.7);
                    }
                  }
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeInOut,
                    child: Card(
                      color: color ?? Colors.white.withOpacity(0.95),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      elevation: 6,
                      child: ListTile(
                        leading: Icon(
                          _answered
                              ? (isCorrect
                                    ? Icons.check_circle
                                    : Icons.circle_outlined)
                              : Icons.circle_outlined,
                          color: _answered
                              ? (isCorrect ? AppTheme.correct : Colors.grey)
                              : Colors.grey,
                        ),
                        title: Text(
                          _options[idx].word,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        onTap: () => _onSelect(idx),
                      ),
                    ),
                  );
                }),
                const Spacer(),
                ElevatedButton(
                  onPressed: _answered ? _next : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 6,
                    minimumSize: const Size.fromHeight(48),
                  ),
                  child: Text(
                    _current < _quizWords.length - 1
                        ? 'Câu tiếp theo'
                        : 'Kết thúc',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
