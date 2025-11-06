import 'package:dartz/dartz.dart';
import 'package:firebase_test/core/errors/failures.dart';

import '../entities/student_entity.dart';

abstract class StudentRepo {
  Future<Either<Failure, void>> addStudent({
    required StudentEntity studentInputEntity,
  });
  Future<Either<Failure, List<StudentEntity>>> getStudent();
  Stream<Either<Failure, List<StudentEntity>>> streamStudent();
  Future<Either<Failure, void>> updateStudent({
    required StudentEntity studentEntity,
    required String documentId,
  });
  Future<Either<Failure, void>> deleteStudent({required String documentId});
}
