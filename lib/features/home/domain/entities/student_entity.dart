class StudentEntity {
  final String id;
  final String studentName;
  final String studentID;
  final int age;
  final bool status;
  final bool isMale;
  final List<String> favouriteSubjects;

  StudentEntity({
    required this.id,
    required this.studentName,
    required this.studentID,
    required this.age,
    required this.status,
    required this.isMale,
    required this.favouriteSubjects,
  });

  StudentEntity copyWith({
    String? id,
    String? studentName,
    String? studentID,
    int? age,
    bool? status,
    bool? isMale,
    List<String>? favouriteSubjects,
  }) {
    return StudentEntity(
      id: id ?? this.id,
      studentName: studentName ?? this.studentName,
      studentID: studentID ?? this.studentID,
      age: age ?? this.age,
      status: status ?? this.status,
      isMale: isMale ?? this.isMale,
      favouriteSubjects: favouriteSubjects ?? this.favouriteSubjects,
    );
  }
}
