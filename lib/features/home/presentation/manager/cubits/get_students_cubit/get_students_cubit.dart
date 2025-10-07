import 'package:bloc/bloc.dart';
import 'package:firebase_test/features/home/domain/entities/student_entity.dart';
import 'package:firebase_test/features/home/domain/repos/student_repo.dart';
import 'package:meta/meta.dart';

part 'get_students_state.dart';

class GetStudentsCubit extends Cubit<GetStudentsState> {
  GetStudentsCubit(this.studentRepo) : super(GetStudentsInitial());

  final StudentRepo studentRepo;

  Future<void> fetchStudents() async {
    emit(GetStudentsLoading());

    var result = await studentRepo.getStudent();
    result.fold(
      (failure) => emit(GetStudentsFailure(failure.message)),
      (students) => emit(GetStudentsSuccess(students)),
    );
  }
}
