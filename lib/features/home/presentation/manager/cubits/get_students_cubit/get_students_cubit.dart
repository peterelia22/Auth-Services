import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../../../core/errors/failures.dart';
import '../../../../domain/entities/student_entity.dart';
import '../../../../domain/repos/student_repo.dart';
import 'package:meta/meta.dart';

part 'get_students_state.dart';

class GetStudentsCubit extends Cubit<GetStudentsState> {
  GetStudentsCubit(this.studentRepo) : super(GetStudentsInitial());

  final StudentRepo studentRepo;
  StreamSubscription<Either<Failure, List<StudentEntity>>>? studentSubscription;

  bool _isClosed = false;

  void fetchStudents() {
    if (_isClosed) return;
    emit(GetStudentsLoading());

    studentSubscription?.cancel();
    studentSubscription = studentRepo.streamStudent().listen(
      (result) {
        if (_isClosed) return;
        result.fold(
          (failure) {
            if (!_isClosed) emit(GetStudentsFailure(failure.toString()));
          },
          (students) {
            if (_isClosed) return;
            final youngStudents = students
                .where((s) => s.age >= 18 && s.age <= 20)
                .toList();
            final adultStudents = students
                .where((s) => s.age >= 21 && s.age <= 35)
                .toList();

            emit(
              GetStudentsSuccess(
                allStudents: students,
                youngStudents: youngStudents,
                adultStudents: adultStudents,
              ),
            );
          },
        );
      },
      onError: (error) {
        if (!_isClosed) emit(GetStudentsFailure(error.toString()));
      },
    );
  }

  @override
  Future<void> close() {
    _isClosed = true;
    studentSubscription?.cancel();
    return super.close();
  }
}
