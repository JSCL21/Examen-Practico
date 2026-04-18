import '../repositories/course_repository.dart';

class UpdateCourseProgressUseCase {
  final CourseRepository repository;

  UpdateCourseProgressUseCase(this.repository);

  Future<void> call(int courseId, int delta) async {
    await repository.updateCourseProgress(courseId, delta);
  }
}
