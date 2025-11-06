import 'package:firebase_test/features/home/domain/entities/student_entity.dart';

class StudentModel {
  final String studentName;
  final String studentID;
  final int age;
  final bool status;
  final bool isMale;
  final List<String> favouriteSubjects;
  StudentModel({
    required this.studentName,
    required this.studentID,
    required this.age,
    required this.status,
    required this.isMale,
    required this.favouriteSubjects,
    this.id,
  });
  factory StudentModel.fromEntity(StudentEntity studentInputEntity) {
    final model = StudentModel(
      studentName: studentInputEntity.studentName,
      studentID: studentInputEntity.studentID,
      age: studentInputEntity.age,
      status: studentInputEntity.status,
      isMale: studentInputEntity.isMale,
      favouriteSubjects: studentInputEntity.favouriteSubjects,
    );
    model.id = studentInputEntity.id;
    return model;
  }
  factory StudentModel.fromJson(Map<String, dynamic> json) {
    final model = StudentModel(
      studentName: json['studentName'] ?? '',
      studentID: json['studentID'] ?? '',
      age: json['age'] ?? 0,
      status: json['status'] ?? false,
      isMale: json['isMale'] ?? true,
      favouriteSubjects: json['favouriteSubjects'] is List
          ? List<String>.from(
              (json['favouriteSubjects'] as List)
                  .map((e) => e.toString().trim())
                  .where((e) => e.isNotEmpty),
            )
          : json['favouriteSubjects'] is String
          ? (json['favouriteSubjects'] as String)
                .split(',')
                .map((e) => e.trim())
                .where((e) => e.isNotEmpty)
                .toList()
          : <String>[],
    );
    model.id = json['id']?.toString();
    return model;
  }

  String? id;

  StudentEntity toEntity() {
    return StudentEntity(
      studentName: studentName,
      studentID: studentID,
      age: age,
      status: status,
      isMale: isMale,
      favouriteSubjects: favouriteSubjects,
      id: id ?? studentID,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'studentName': studentName,
      'studentID': studentID,
      'age': age,
      'status': status,
      'isMale': isMale,
      'favouriteSubjects': favouriteSubjects,
    };
  }
}
