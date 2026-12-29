class UserProgress {
  const UserProgress({
    required this.completedTopicIds,
    required this.bookmarkedTopicIds,
    required this.bestQuizScore,
    required this.quizzesTaken,
  });

  final Set<String> completedTopicIds;
  final Set<String> bookmarkedTopicIds;
  final int bestQuizScore;
  final int quizzesTaken;

  int get xp => (completedTopicIds.length * 50) + (bestQuizScore * 15);

  String get rankTitle {
    if (xp >= 400) return 'Commons Steward';
    if (xp >= 250) return 'Rights Advocate';
    if (xp >= 120) return 'License Explorer';
    return 'Legal Learner';
  }
}
