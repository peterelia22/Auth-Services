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
  Stream<Either<Failure, List<StudentEntity>>> streamStudent() {
    try {
      return databaseService
          .streamData(path: BackendEndpoint.getStudentData)
          .map((dynamic rawData) {
            try {
              final data = (rawData as List).cast<Map<String, dynamic>>();
              final List<StudentEntity> students = data
                  .map((e) => StudentModel.fromJson(e).toEntity())
                  .where((student) => student.age >= 18 && student.age <= 35)
                  .toList();

              return Right<Failure, List<StudentEntity>>(students);
            } catch (e) {
              log('Error processing student stream data: $e');
              return Left<Failure, List<StudentEntity>>(
                ServerFailure('Failed to process student data: $e'),
              );
            }
          })
          .handleError((error) {
            log('Error in student stream: $error');
            return Left<Failure, List<StudentEntity>>(
              ServerFailure('Failed to stream students: $error'),
            );
          });
    } catch (e) {
      log('Failed to create student stream: $e');
      return Stream.value(
        Left<Failure, List<StudentEntity>>(
          ServerFailure('Failed to stream students: $e'),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, void>> addStudent({
    required StudentEntity studentInputEntity,
  }) async {
    try {
      await databaseService.addData(
        documentId: studentInputEntity.id,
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

  @override
  Future<Either<Failure, void>> updateStudent({
    required StudentEntity studentEntity,
    required String documentId,
  }) async {
    try {
      await databaseService.updateData(
        path: BackendEndpoint.addStudentData,
        data: StudentModel.fromEntity(studentEntity).toJson(),
        documentId: documentId,
      );
      return const Right(null);
    } catch (e) {
      log('Failed to update Student : $e');
      return Left(ServerFailure('Failed to update student: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteStudent({
    required String documentId,
  }) async {
    try {
      await databaseService.deleteData(
        path: BackendEndpoint.addStudentData,
        documentId: documentId,
      );
      return const Right(null);
    } catch (e) {
      log('Failed to delete Student : $e');
      return Left(ServerFailure('Failed to delete student: $e'));
    }
  }
}
