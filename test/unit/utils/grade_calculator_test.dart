import 'package:flutter_test/flutter_test.dart';

import 'package:pz121/utils/grade_calculator.dart';

void main() {
  group('GradeCalculator', () {
    late List<double> grades;

    setUp(() {
      grades = [80.0, 90.0, 100.0];
    });

    test('calculateAverage returns correct average', () {
      final input = grades;

      final result = GradeCalculator.calculateAverage(input);

      expect(result, 90.0);
    });

    test('calculateAverage returns 0 for empty list', () {
      const input = <double>[];

      final result = GradeCalculator.calculateAverage(input);

      expect(result, 0.0);
    });

    test('calculateGPA returns 4.0 for score 90', () {
      const input = [90.0];

      final result = GradeCalculator.calculateGPA(input);

      expect(result, 4.0);
    });

    test('calculateGPA returns 3.0 for score 75', () {
      const input = [75.0];

      final result = GradeCalculator.calculateGPA(input);

      expect(result, 3.0);
    });

    test('calculateGPA returns 2.0 for score 60', () {
      const input = [60.0];

      final result = GradeCalculator.calculateGPA(input);

      expect(result, 2.0);
    });

    test('getLetterGrade returns A', () {
      const score = 95.0;

      final result = GradeCalculator.getLetterGrade(score);

      expect(result, 'A');
    });

    test('getLetterGrade returns B', () {
      const score = 85.0;

      final result = GradeCalculator.getLetterGrade(score);

      expect(result, 'B');
    });

    test('getLetterGrade returns C', () {
      const score = 75.0;

      final result = GradeCalculator.getLetterGrade(score);

      expect(result, 'C');
    });

    test('getLetterGrade returns D', () {
      const score = 65.0;

      final result = GradeCalculator.getLetterGrade(score);

      expect(result, 'D');
    });

    test('getLetterGrade returns F', () {
      const score = 40.0;

      final result = GradeCalculator.getLetterGrade(score);

      expect(result, 'F');
    });

    test('isPassingGrade returns true for 60', () {
      const score = 60.0;

      final result = GradeCalculator.isPassingGrade(score);

      expect(result, isTrue);
    });

    test('isPassingGrade returns false for 59', () {
      const score = 59.0;

      final result = GradeCalculator.isPassingGrade(score);

      expect(result, isFalse);
    });

    test('calculateAverage throws ArgumentError for grade greater than 100', () {
      const input = [120.0];

      expect(
        () => GradeCalculator.calculateAverage(input),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('calculateGPA returns 0.0 for all grades 0', () {
      const input = [0.0, 0.0, 0.0];

      final result = GradeCalculator.calculateGPA(input);

      expect(result, 0.0);
    });
  });
}