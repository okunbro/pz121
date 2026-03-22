import '../models/student.dart';
import '../repositories/student_repository.dart';
import '../utils/grade_calculator.dart';

class CourseManager {
  final StudentRepository repository;

  CourseManager({required this.repository});

  void addGrade(String studentId, String courseId, double grade) {
    if (grade < 0 || grade > 100) {
      throw ArgumentError('Grade must be between 0 and 100');
    }

    final student = repository.getStudentById(studentId);

    if (student == null) {
      throw StateError('Student not found');
    }

    final updatedGrades = Map<String, double>.from(student.grades);
    updatedGrades[courseId] = grade;

    final updatedStudent = student.copyWith(grades: updatedGrades);
    repository.saveStudent(updatedStudent);
  }

  Map<String, dynamic> getStudentReport(String studentId) {
    final student = repository.getStudentById(studentId);

    if (student == null) {
      throw StateError('Student not found');
    }

    return {
      'studentId': student.id,
      'name': student.name,
      'grades': student.grades,
      'averageGrade': student.averageGrade,
      'letterGrade': GradeCalculator.getLetterGrade(student.averageGrade),
      'isPassing': GradeCalculator.isPassingGrade(student.averageGrade),
    };
  }

  List<Student> getTopStudents(int n) {
    if (n <= 0) return [];

    final students = List<Student>.from(repository.getAllStudents());

    students.sort((a, b) => b.averageGrade.compareTo(a.averageGrade));

    return students.take(n).toList();
  }
}