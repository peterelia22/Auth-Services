import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../domain/repos/student_repo.dart';

part 'delete_student_state.dart';

class DeleteStudentCubit extends Cubit<DeleteStudentState> {
  DeleteStudentCubit(this.studentRepo) : super(DeleteStudentInitial());
  final StudentRepo studentRepo;
  Future<void> deleteStudent({required String documentId}) async {
    emit(DeleteStudentLoading());

    var result = await studentRepo.deleteStudent(documentId: documentId);

    result.fold(
      (failure) => emit(DeleteStudentFailure(failure.message)),
      (r) => emit(DeleteStudentSuccess()),
    );
  }
}
