enum SubjectType {
  math,
  physics,
  chemistry,
  biology,
  history,
}

extension SubjectTypeX on SubjectType {
  String get title => switch (this) {
        SubjectType.math => 'Математика',
        SubjectType.physics => 'Физика',
        SubjectType.chemistry => 'Химия',
        SubjectType.biology => 'Биология',
        SubjectType.history => 'История',
      };
}

