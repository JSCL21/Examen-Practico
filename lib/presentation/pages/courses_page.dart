import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/course_providers.dart';
import '../widgets/course_card.dart';

class CoursesPage extends ConsumerStatefulWidget {
  const CoursesPage({super.key});

  @override
  ConsumerState<CoursesPage> createState() => _CoursesPageState();
}

class _CoursesPageState extends ConsumerState<CoursesPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final courseState = ref.watch(courseListNotifierProvider);

    return RefreshIndicator(
      onRefresh: () => ref.read(courseListNotifierProvider.notifier).refresh(),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Cursos disponibles', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      labelText: 'Buscar cursos',
                      hintText: 'Palabra clave o tema',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          ref.read(courseListNotifierProvider.notifier).resetFilter();
                        },
                      ),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onSubmitted: (value) {
                      ref.read(courseListNotifierProvider.notifier).search(value);
                    },
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
          courseState.when(
            data: (courses) {
              if (courses.isEmpty) {
                return SliverFillRemaining(
                  child: Center(child: Text('No se encontró ningún curso.', style: Theme.of(context).textTheme.bodyLarge)),
                );
              }
              return SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final course = courses[index];
                    return CourseCard(
                      course: course,
                      onSimulateProgress: () {
                        ref.read(courseListNotifierProvider.notifier).simulateProgress(course.id);
                      },
                    );
                  },
                  childCount: courses.length,
                ),
              );
            },
            loading: () => SliverFillRemaining(
              child: Center(child: CircularProgressIndicator(color: Theme.of(context).colorScheme.primary)),
            ),
            error: (error, stack) => SliverFillRemaining(
              child: Center(child: Text('Error cargando cursos: $error')),
            ),
          ),
        ],
      ),
    );
  }
}
