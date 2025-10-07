import 'package:firebase_test/features/home/domain/entities/student_entity.dart';

class StudentModel {
  final String studentName;
  final num studentID;
  final bool status;

  StudentModel({
    required this.studentName,
    required this.studentID,
    required this.status,
  });
  factory StudentModel.fromEntity(StudentEntity studentInputEntity) {
    return StudentModel(
      studentName: studentInputEntity.studentName,
      studentID: studentInputEntity.studentID,
      status: studentInputEntity.status,
    );
  }
  factory StudentModel.fromJson(Map<String, dynamic> json) {
    return StudentModel(
      studentName: json['studentName'] ?? '',
      studentID: json['studentID'] ?? 0,
      status: json['status'] ?? false,
    );
  }

  StudentEntity toEntity() {
    return StudentEntity(
      studentName: studentName,
      studentID: studentID,
      status: status,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'studentName': studentName,
      'studentID': studentID,
      'status': status,
    };
  }
}
