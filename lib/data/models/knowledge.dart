/// 领域
enum KnowledgeDomain {
  space('SPACE', 'ASTRONOMY'),
  history('HISTORY', 'EXPLORATION'),
  art('ART', 'CULTURE'),
  science('SCIENCE', 'PHYSICS'),
  nature('NATURE', 'BIOLOGY'),
  literature('LITERATURE', 'PHILOSOPHY'),
  philosophy('PHILOSOPHY', 'IDEAS'),
  psychology('PSYCHOLOGY', 'MIND'),
  technology('TECHNOLOGY', 'INNOVATION'),
  music('MUSIC', 'SOUND'),
  architecture('ARCHITECTURE', 'DESIGN'),
  medicine('MEDICINE', 'HEALTH');

  final String label;
  final String sublabel;
  const KnowledgeDomain(this.label, this.sublabel);
}

/// 文章的一节：可选小标题 + 若干段落。
class ArticleSection {
  final String? heading;
  final List<String> paragraphs;

  const ArticleSection({this.heading, required this.paragraphs});
}

/// 知识文章的数据模型。
class Knowledge {
  final String id;
  final String title;
  final String subtitle;
  final KnowledgeDomain domain;
  final String coverImageUrl;
  final String heroImageUrl;
  final List<ArticleSection> body;
  final String didYouKnow;
  final List<ChallengeQuestion> challenges;

  const Knowledge({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.domain,
    required this.coverImageUrl,
    required this.heroImageUrl,
    required this.body,
    required this.didYouKnow,
    required this.challenges,
  });

  /// 正文总词数，用来估算阅读时长。
  int get wordCount {
    var count = 0;
    for (final section in body) {
      for (final paragraph in section.paragraphs) {
        count += paragraph
            .split(RegExp(r'\s+'))
            .where((word) => word.isNotEmpty)
            .length;
      }
    }
    return count;
  }

  /// 按每分钟 200 词估算，最少 1 分钟。
  int get readingMinutes => ((wordCount / 200).ceil()).clamp(1, 99).toInt();
}

/// 挑战题。
class ChallengeQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;

  const ChallengeQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
  });
}

/// 用户答题状态。
enum KnowledgeStatus {
  locked,
  reading,
  challenge,
  completed,
  unlocked,
}
