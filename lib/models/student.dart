class Student {
  final String id;
  final String name;
  final Map<String, double> grades;

  Student({
    required this.id,
    required this.name,
    Map<String, double>? grades,
  }) : grades = Map.unmodifiable(grades ?? {});

  double get averageGrade {
    if (grades.isEmpty) return 0.0;

    final values = grades.values.toList();
    return values.reduce((a, b) => a + b) / values.length;
  }

  factory Student.fromJson(Map<String, dynamic> json) {
    final rawGrades = (json['grades'] as Map<String, dynamic>?) ?? {};

    return Student(
      id: json['id'].toString(),
      name: json['name'] as String,
      grades: rawGrades.map(
        (key, value) => MapEntry(key, (value as num).toDouble()),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'grades': Map<String, double>.from(grades),
    };
  }

  Student copyWith({
    String? id,
    String? name,
    Map<String, double>? grades,
  }) {
    return Student(
      id: id ?? this.id,
      name: name ?? this.name,
      grades: grades ?? this.grades,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Student &&
        other.id == id &&
        other.name == name &&
        _mapsEqual(other.grades, grades);
  }

  @override
  int get hashCode => Object.hash(id, name, _mapHash(grades));
}

bool _mapsEqual(Map<String, double> a, Map<String, double> b) {
  if (a.length != b.length) return false;

  for (final entry in a.entries) {
    if (!b.containsKey(entry.key)) return false;
    if (b[entry.key] != entry.value) return false;
  }

  return true;
}

int _mapHash(Map<String, double> map) {
  final entries = map.entries.toList()
    ..sort((a, b) => a.key.compareTo(b.key));

  return Object.hashAll(
    entries.map((entry) => Object.hash(entry.key, entry.value)),
  );
}