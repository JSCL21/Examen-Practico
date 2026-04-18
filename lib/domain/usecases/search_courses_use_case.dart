import '../entities/course.dart';
import '../repositories/course_repository.dart';

class SearchCoursesUseCase {
  final CourseRepository repository;

  SearchCoursesUseCase(this.repository);

  Future<List<Course>> call(String query) async {
    if (query.trim().isEmpty) {
      return repository.getCourses();
    }
    return repository.searchCourses(query);
  }
}
