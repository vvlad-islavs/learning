import 'package:learning/features/encyclopedia/encyclopedia.dart';
import 'package:objectbox/objectbox.dart';

@Entity()
class SubjectDto {
  SubjectDto({
    this.id = 0,
    required this.typeIndex,
    required this.title,
    required this.description,
  });

  @Id()
  int id;

  int typeIndex;
  String title;
  String description;

  SubjectEntity toEntity() {
    final type = SubjectType.values.elementAt(typeIndex.clamp(0, SubjectType.values.length - 1));
    return SubjectEntity(id: id, type: type, title: title, description: description);
  }

  static SubjectDto fromEntity(SubjectEntity e) => SubjectDto(
        id: e.id,
        typeIndex: e.type.index,
        title: e.title,
        description: e.description,
      );
}

