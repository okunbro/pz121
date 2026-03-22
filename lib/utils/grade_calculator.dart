class GradeCalculator {
  static double calculateAverage(List<double> grades) {
    _validateGrades(grades);

    if (grades.isEmpty) return 0.0;

    return grades.reduce((a, b) => a + b) / grades.length;
  }

  static double calculateGPA(List<double> grades) {
    final average = calculateAverage(grades);

    if (average >= 90) return 4.0;
    if (average >= 75) return 3.0;
    if (average >= 60) return 2.0;
    return 0.0;
  }

  static String getLetterGrade(double score) {
    _validateScore(score);

    if (score >= 90) return 'A';
    if (score >= 80) return 'B';
    if (score >= 70) return 'C';
    if (score >= 60) return 'D';
    return 'F';
  }

  static bool isPassingGrade(double score) {
    _validateScore(score);
    return score >= 60;
  }

  static void _validateGrades(List<double> grades) {
    for (final grade in grades) {
      _validateScore(grade);
    }
  }

  static void _validateScore(double score) {
    if (score < 0 || score > 100) {
      throw ArgumentError('Grade must be between 0 and 100');
    }
  }
}