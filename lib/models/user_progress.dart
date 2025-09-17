class UserProgress {
  int score;
  int streak;
  int level;
  List<String> badges;

  UserProgress({
    required this.score,
    required this.streak,
    required this.level,
    required this.badges,
  });

  factory UserProgress.initial() =>
      UserProgress(score: 0, streak: 0, level: 1, badges: []);

  factory UserProgress.fromJson(Map<String, dynamic> json) => UserProgress(
    score: json['score'] ?? 0,
    streak: json['streak'] ?? 0,
    level: json['level'] ?? 1,
    badges: List<String>.from(json['badges'] ?? []),
  );

  Map<String, dynamic> toJson() => {
    'score': score,
    'streak': streak,
    'level': level,
    'badges': badges,
  };
}
