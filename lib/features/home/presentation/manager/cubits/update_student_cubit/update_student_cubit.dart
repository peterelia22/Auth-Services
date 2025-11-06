import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../domain/entities/student_entity.dart';
import '../../../../domain/repos/student_repo.dart';

part 'update_student_state.dart';

class UpdateStudentCubit extends Cubit<UpdateStudentState> {
  UpdateStudentCubit(this.studentRepo) : super(UpdateStudentInitial());
  final StudentRepo studentRepo;
  Future<void> updateStudent({
    required StudentEntity student,
    required String documentId,
  }) async {
    emit(UpdateStudentLoading());

    var result = await studentRepo.updateStudent(
      studentEntity: student,
      documentId: documentId,
    );

    result.fold(
      (failure) => emit(UpdateStudentFailure(failure.message)),
      (r) => emit(UpdateStudentSuccess(student)),
    );
  }
}
