import 'package:learning/features/encyclopedia/encyclopedia.dart';
import 'package:objectbox/objectbox.dart';

@Entity()
class TopicDto {
  TopicDto({
    this.id = 0,
    required this.subjectId,
    required this.title,
    required this.preview,
    required this.content,
    required this.sources,
  });

  @Id()
  int id;

  int subjectId;
  String title;
  String preview;
  String content;
  String sources;

  TopicEntity toEntity() => TopicEntity(
        id: id,
        subjectId: subjectId,
        title: title,
        preview: preview,
        content: content,
        sources: sources
            .split('\n')
            .map((e) => e.trim())
            .where((e) => e.isNotEmpty)
            .toList(growable: false),
      );

  static TopicDto fromEntity(TopicEntity e) => TopicDto(
        id: e.id,
        subjectId: e.subjectId,
        title: e.title,
        preview: e.preview,
        content: e.content,
        sources: e.sources.join('\n'),
      );
}

