import 'package:flutter/material.dart';
import '../../domain/entities/course.dart';

class CourseCard extends StatelessWidget {
  final Course course;
  final VoidCallback onSimulateProgress;

  const CourseCard({
    super.key,
    required this.course,
    required this.onSimulateProgress,
  });

  @override
  Widget build(BuildContext context) {
    final progressValue = course.progress / 100;

    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    course.title,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                Chip(
                  backgroundColor: _chipColor(context, course.status),
                  label: Text(course.status),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              course.description,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Icon(Icons.bar_chart, size: 20),
                const SizedBox(width: 8),
                Text('${course.modules} módulos'),
              ],
            ),
            const SizedBox(height: 16),
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: progressValue),
              duration: const Duration(milliseconds: 800),
              builder: (context, value, _) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LinearProgressIndicator(
                      value: value,
                      minHeight: 10,
                      color: Theme.of(context).colorScheme.primary,
                      backgroundColor: Colors.grey.shade300,
                    ),
                    const SizedBox(height: 8),
                    Text('${course.progress}% completado'),
                  ],
                );
              },
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton.icon(
                  onPressed: onSimulateProgress,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Simular avance'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _chipColor(BuildContext context, String status) {
    switch (status) {
      case 'Completado':
        return Colors.green.shade200;
      case 'En progreso':
        return Colors.amber.shade200;
      default:
        return Theme.of(context).colorScheme.primaryContainer;
    }
  }
}
