class TopicEntity {
  const TopicEntity({
    required this.id,
    required this.subjectId,
    required this.title,
    required this.preview,
    required this.content,
    required this.sources,
  });

  final int id;
  final int subjectId;
  final String title;
  final String preview;
  final String content;
  final List<String> sources;
}

