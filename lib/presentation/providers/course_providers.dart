import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/course_local_data_source.dart';
import '../../data/repositories/course_repository_impl.dart';
import '../../domain/usecases/get_courses_use_case.dart';
import '../../domain/usecases/search_courses_use_case.dart';
import '../../domain/usecases/update_course_progress_use_case.dart';
import '../../domain/entities/course.dart';

final courseLocalDataSourceProvider = Provider((_) => CourseLocalDataSource());

final courseRepositoryProvider = Provider(
  (ref) => CourseRepositoryImpl(ref.read(courseLocalDataSourceProvider)),
);

final getCoursesUseCaseProvider = Provider(
  (ref) => GetCoursesUseCase(ref.read(courseRepositoryProvider)),
);

final searchCoursesUseCaseProvider = Provider(
  (ref) => SearchCoursesUseCase(ref.read(courseRepositoryProvider)),
);

final updateCourseProgressUseCaseProvider = Provider(
  (ref) => UpdateCourseProgressUseCase(ref.read(courseRepositoryProvider)),
);

final courseListNotifierProvider = AsyncNotifierProvider<CourseListNotifier, List<Course>>(
  () => CourseListNotifier(),
);

class CourseListNotifier extends AsyncNotifier<List<Course>> {
  late final GetCoursesUseCase _getCoursesUseCase;
  late final SearchCoursesUseCase _searchCoursesUseCase;
  late final UpdateCourseProgressUseCase _updateCourseProgressUseCase;

  @override
  Future<List<Course>> build() async {
    _getCoursesUseCase = ref.read(getCoursesUseCaseProvider);
    _searchCoursesUseCase = ref.read(searchCoursesUseCaseProvider);
    _updateCourseProgressUseCase = ref.read(updateCourseProgressUseCaseProvider);
    return _getCoursesUseCase();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _getCoursesUseCase());
  }

  Future<void> search(String query) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _searchCoursesUseCase(query));
  }

  Future<void> resetFilter() async {
    await refresh();
  }

  Future<void> simulateProgress(int courseId) async {
    await AsyncValue.guard(() => _updateCourseProgressUseCase(courseId, 10));
    await refresh();
  }
}
