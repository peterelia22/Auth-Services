import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:firebase_test/core/errors/failures.dart';
import 'package:firebase_test/core/srevices/database_sevice.dart';
import 'package:firebase_test/core/utils/backend_endpoints.dart';
import 'package:firebase_test/features/home/data/models/student_model.dart';
import 'package:firebase_test/features/home/domain/entities/student_entity.dart';
import 'package:firebase_test/features/home/domain/repos/student_repo.dart';

class StudentRepoImpl implements StudentRepo {
  final DatabaseService databaseService;

  StudentRepoImpl(this.databaseService);

  @override
  Stream streamStudent({required String path, Map<String, dynamic>? query}) {
    // TODO: implement streamStudent
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, void>> addStudent({
    required StudentEntity studentInputEntity,
  }) async {
    try {
      await databaseService.addData(
        path: BackendEndpoint.addStudentData,
        data: StudentModel.fromEntity(studentInputEntity).toJson(),
      );
      return const Right(null);
    } catch (e) {
      log('Failed to Add Student : $e');
      return Left(ServerFailure('Failed to add student: $e'));
    }
  }

  @override
  Future<Either<Failure, List<StudentEntity>>> getStudent() async {
    try {
      var students =
          await databaseService.getData(path: BackendEndpoint.getStudentData)
              as List<Map<String, dynamic>>;
      List<StudentModel> studentsList = students
          .map((e) => StudentModel.fromJson(e))
          .toList();
      List<StudentEntity> studentsEntityList = studentsList
          .map((e) => e.toEntity())
          .toList();
      return right(studentsEntityList);
    } catch (e) {
      log('Failed to fetch Students Student : $e');
      return left(ServerFailure('Failed to fetch Students $e'));
    }
  }
}
