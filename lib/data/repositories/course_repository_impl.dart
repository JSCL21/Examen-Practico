import '../../domain/entities/course.dart';
import '../../domain/repositories/course_repository.dart';
import '../datasources/course_local_data_source.dart';
import '../models/course_model.dart';

class CourseRepositoryImpl implements CourseRepository {
  final CourseLocalDataSource dataSource;

  CourseRepositoryImpl(this.dataSource);

  @override
  Future<List<Course>> getCourses() async {
    final courses = await dataSource.getCourses();
    return courses.map((course) => _toEntity(course)).toList();
  }

  @override
  Future<List<Course>> searchCourses(String query) async {
    final courses = await dataSource.searchCourses(query);
    return courses.map((course) => _toEntity(course)).toList();
  }

  @override
  Future<void> updateCourseProgress(int courseId, int delta) async {
    final course = await dataSource.getCourseById(courseId);
    if (course == null) return;
    final newProgress = (course.progress + delta).clamp(0, 100);
    final newStatus = _statusForProgress(newProgress);
    final updatedCourse = CourseModel(
      id: course.id,
      title: course.title,
      description: course.description,
      status: newStatus,
      progress: newProgress,
      modules: course.modules,
    );
    await dataSource.updateCourse(updatedCourse);
  }

  Course _toEntity(CourseModel model) {
    return Course(
      id: model.id,
      title: model.title,
      description: model.description,
      status: model.status,
      progress: model.progress,
      modules: model.modules,
    );
  }

  String _statusForProgress(int progress) {
    if (progress >= 100) return 'Completado';
    if (progress >= 60) return 'En progreso';
    return 'Iniciado';
  }
}
