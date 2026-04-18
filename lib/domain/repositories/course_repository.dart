import '../entities/course.dart';

abstract class CourseRepository {
  Future<List<Course>> getCourses();
  Future<List<Course>> searchCourses(String query);
  Future<void> updateCourseProgress(int courseId, int delta);
}
