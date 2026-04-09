import 'package:learning/features/encyclopedia/encyclopedia.dart';

class SubjectEntity {
  const SubjectEntity({
    required this.id,
    required this.type,
    required this.title,
    required this.description,
  });

  final int id;
  final SubjectType type;
  final String title;
  final String description;
}

