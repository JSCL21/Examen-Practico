import 'package:sqflite/sqflite.dart';

import '../../core/database/database_provider.dart';
import '../models/course_model.dart';

class CourseLocalDataSource {
  CourseLocalDataSource();

  Future<List<CourseModel>> getCourses() async {
    final db = await DatabaseProvider.instance.database;
    await _ensureSeeded(db);
    final rows = await db.query('courses', orderBy: 'progress DESC, title ASC');
    return rows.map((row) => CourseModel.fromMap(row)).toList();
  }

  Future<List<CourseModel>> searchCourses(String query) async {
    final db = await DatabaseProvider.instance.database;
    await _ensureSeeded(db);
    final rows = await db.query(
      'courses',
      where: 'title LIKE ? OR description LIKE ?',
      whereArgs: ['%$query%', '%$query%'],
      orderBy: 'progress DESC, title ASC',
    );
    return rows.map((row) => CourseModel.fromMap(row)).toList();
  }

  Future<CourseModel?> getCourseById(int id) async {
    final db = await DatabaseProvider.instance.database;
    final rows = await db.query(
      'courses',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return CourseModel.fromMap(rows.first);
  }

  Future<void> updateCourse(CourseModel course) async {
    final db = await DatabaseProvider.instance.database;
    await db.update(
      'courses',
      course.toMap(),
      where: 'id = ?',
      whereArgs: [course.id],
    );
  }

  Future<void> _ensureSeeded(Database db) async {
    final count = Sqflite.firstIntValue(
      await db.rawQuery('SELECT COUNT(*) FROM courses'),
    );
    if (count == 0) {
      await _insertDefaultCourses(db);
    }
  }

  Future<void> _insertDefaultCourses(Database db) async {
    final initialCourses = <CourseModel>[
      const CourseModel(
        id: 1,
        title: 'Diseño UX/UI',
        description: 'Aprende prototipado y experiencias móviles modernas.',
        status: 'En progreso',
        progress: 32,
        modules: 6,
      ),
      const CourseModel(
        id: 2,
        title: 'Programación Flutter',
        description: 'Construye apps nativas con Flutter y Dart.',
        status: 'En progreso',
        progress: 58,
        modules: 8,
      ),
      const CourseModel(
        id: 3,
        title: 'Metodologías ágiles',
        description: 'Aplica Scrum y Kanban en equipos de desarrollo.',
        status: 'Completado',
        progress: 100,
        modules: 5,
      ),
      const CourseModel(
        id: 4,
        title: 'Gestión de proyectos',
        description: 'Planifica, controla y entrega un curso corto con éxito.',
        status: 'Iniciado',
        progress: 18,
        modules: 4,
      ),
    ];

    for (final course in initialCourses) {
      await db.insert('courses', course.toMap());
    }
  }
}
