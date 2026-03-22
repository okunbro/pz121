import 'package:flutter_test/flutter_test.dart';

import 'package:pz121/models/student.dart';

void main() {
  group('Student Model', () {
    late Map<String, dynamic> validJson;
    late Student student;

    setUp(() {
      validJson = {
        'id': '1',
        'name': 'Alice',
        'grades': {
          'math': 90.0,
          'history': 80.0,
        },
      };

      student = Student(
        id: '1',
        name: 'Alice',
        grades: {
          'math': 90.0,
          'history': 80.0,
        },
      );
    });

    test('fromJson creates Student from valid JSON', () {
      final json = validJson;

      final result = Student.fromJson(json);

      expect(result.id, '1');
      expect(result.name, 'Alice');
      expect(result.grades['math'], 90.0);
      expect(result.grades['history'], 80.0);
    });

    test('toJson converts Student to JSON', () {
      final model = student;

      final json = model.toJson();

      expect(json['id'], '1');
      expect(json['name'], 'Alice');
      expect((json['grades'] as Map<String, double>)['math'], 90.0);
      expect((json['grades'] as Map<String, double>)['history'], 80.0);
    });

    test('copyWith creates new instance with updated fields', () {
      final original = student;

      final updated = original.copyWith(name: 'Bob');

      expect(updated.name, 'Bob');
      expect(updated.id, '1');
      expect(updated.grades['math'], 90.0);
    });

    test('averageGrade returns correct average', () {
      final model = student;

      final result = model.averageGrade;

      expect(result, 85.0);
    });

    test('equality works correctly', () {
      final student1 = Student(
        id: '1',
        name: 'Alice',
        grades: {'math': 90.0},
      );
      final student2 = Student(
        id: '1',
        name: 'Alice',
        grades: {'math': 90.0},
      );
      final student3 = Student(
        id: '2',
        name: 'Bob',
        grades: {'math': 70.0},
      );

      expect(student1, equals(student2));
      expect(student1, isNot(equals(student3)));
    });
  });
}