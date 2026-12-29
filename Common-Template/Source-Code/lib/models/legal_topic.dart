class TopicSection {
  const TopicSection({
    required this.heading,
    required this.body,
  });

  final String heading;
  final String body;
}

class MythVsFact {
  const MythVsFact({
    required this.myth,
    required this.fact,
  });

  final String myth;
  final String fact;
}

class LegalTopic {
  const LegalTopic({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.readMinutes,
    required this.difficulty,
    required this.overview,
    required this.sections,
    required this.keyTakeaways,
    required this.scenario,
    required this.mythVsFact,
  });

  final String id;
  final String title;
  final String subtitle;
  final String category;
  final int readMinutes;
  final String difficulty;
  final String overview;
  final List<TopicSection> sections;
  final List<String> keyTakeaways;
  final String scenario;
  final MythVsFact mythVsFact;
}
