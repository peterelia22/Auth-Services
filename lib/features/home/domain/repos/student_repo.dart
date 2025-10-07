import 'package:dartz/dartz.dart';
import 'package:firebase_test/core/errors/failures.dart';

import '../entities/student_entity.dart';

abstract class StudentRepo {
  Future<Either<Failure, void>> addStudent({
    required StudentEntity studentInputEntity,
  });
  Future<Either<Failure, List<StudentEntity>>> getStudent();
  Stream<dynamic> streamStudent({
    required String path,
    Map<String, dynamic>? query,
  });
}
