import '../models/student.dart';

abstract class StudentRepository {
  Student? getStudentById(String studentId);
  List<Student> getAllStudents();
  void saveStudent(Student student);
}