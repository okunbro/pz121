import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:pz121/models/student.dart';
import 'package:pz121/repositories/student_repository.dart';
import 'package:pz121/services/course_manager.dart';

class MockStudentRepository extends Mock implements StudentRepository {}

class FakeStudent extends Fake implements Student {}

void main() {
  setUpAll(() {
    registerFallbackValue(FakeStudent());
  });

  group('CourseManager', () {
    late MockStudentRepository mockRepository;
    late CourseManager courseManager;

    late Student student1;
    late Student student2;
    late Student student3;

    setUp(() {
      mockRepository = MockStudentRepository();
      courseManager = CourseManager(repository: mockRepository);

      student1 = Student(
        id: '1',
        name: 'Alice',
        grades: {'math': 90.0, 'history': 80.0},
      );

      student2 = Student(
        id: '2',
        name: 'Bob',
        grades: {'math': 95.0, 'history': 95.0},
      );

      student3 = Student(
        id: '3',
        name: 'Charlie',
        grades: {'math': 60.0, 'history': 70.0},
      );
    });

    test('addGrade updates student and calls repository methods', () {
      when(() => mockRepository.getStudentById('1')).thenReturn(student1);
      when(() => mockRepository.saveStudent(any())).thenReturn(null);

      courseManager.addGrade('1', 'physics', 100.0);

      verify(() => mockRepository.getStudentById('1')).called(1);

      final captured =
          verify(() => mockRepository.saveStudent(captureAny())).captured.single
              as Student;

      expect(captured.grades['physics'], 100.0);
      expect(captured.name, 'Alice');
    });

    test('getStudentReport returns correct report data', () {
      when(() => mockRepository.getStudentById('1')).thenReturn(student1);

      final report = courseManager.getStudentReport('1');

      expect(report['studentId'], '1');
      expect(report['name'], 'Alice');
      expect(report['averageGrade'], 85.0);
      expect(report['letterGrade'], 'B');
      expect(report['isPassing'], isTrue);

      verify(() => mockRepository.getStudentById('1')).called(1);
    });

    test('getTopStudents returns top N students by average grade', () {
      when(() => mockRepository.getAllStudents()).thenReturn([
            student1,
            student2,
            student3,
          ]);

      final result = courseManager.getTopStudents(2);

      expect(result.length, 2);
      expect(result[0].id, '2');
      expect(result[1].id, '1');

      verify(() => mockRepository.getAllStudents()).called(1);
    });

    test('addGrade throws StateError when student does not exist', () {
      when(() => mockRepository.getStudentById('99')).thenReturn(null);

      expect(
        () => courseManager.addGrade('99', 'math', 80.0),
        throwsA(isA<StateError>()),
      );
    });

    test('addGrade throws ArgumentError for invalid grade', () {
      expect(
        () => courseManager.addGrade('1', 'math', 150.0),
        throwsA(isA<ArgumentError>()),
      );
    });
  });
}