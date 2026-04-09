import 'package:learning/features/tasks/tasks.dart';
import 'package:objectbox/objectbox.dart';

@Entity()
class LearningTaskDto {
  LearningTaskDto({
    this.id = 0,
    required this.subjectId,
    required this.topicId,
    required this.question,
    required this.answer,
    required this.solution,
  });

  @Id()
  int id;

  int subjectId;
  int topicId;
  String question;
  String answer;
  String solution;

  LearningTaskEntity toEntity() => LearningTaskEntity(
        id: id,
        subjectId: subjectId,
        topicId: topicId,
        question: question,
        answer: answer,
        solution: solution,
      );

  static LearningTaskDto fromEntity(LearningTaskEntity e) => LearningTaskDto(
        id: e.id,
        subjectId: e.subjectId,
        topicId: e.topicId,
        question: e.question,
        answer: e.answer,
        solution: e.solution,
      );
}

