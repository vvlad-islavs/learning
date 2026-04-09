class LearningTaskEntity {
  const LearningTaskEntity({
    required this.id,
    required this.subjectId,
    required this.topicId,
    required this.question,
    required this.answer,
    required this.solution,
  });

  final int id;
  final int subjectId;
  final int topicId;
  final String question;
  final String answer;
  final String solution;
}

