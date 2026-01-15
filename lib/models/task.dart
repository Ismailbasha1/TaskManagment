class Task {
  final int? id;
  final String title;
  final bool isCompleted;

  Task({
    this.id,
    required this.title,
    this.isCompleted = false,
  });

  Task copyWith({
    int? id,
    String? title,
    bool? isCompleted,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'isCompleted': isCompleted ? 1 : 0,
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'] as int?,
      title: map['title'] as String,
      isCompleted: (map['isCompleted'] as int) == 1,
    );
  }
}







// class Task {
//   String title;
//   bool isCompleted;
//
//   Task({
//     required this.title,
//     this.isCompleted = false,
//   });
// }
