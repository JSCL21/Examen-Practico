class Course {
  final int id;
  final String title;
  final String description;
  final String status;
  final int progress;
  final int modules;

  const Course({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.progress,
    required this.modules,
  });

  Course copyWith({
    int? id,
    String? title,
    String? description,
    String? status,
    int? progress,
    int? modules,
  }) {
    return Course(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      status: status ?? this.status,
      progress: progress ?? this.progress,
      modules: modules ?? this.modules,
    );
  }
}
