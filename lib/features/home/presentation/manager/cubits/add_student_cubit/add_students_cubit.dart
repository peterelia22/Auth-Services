import 'package:bloc/bloc.dart';
import 'package:firebase_test/features/home/domain/entities/student_entity.dart';
import 'package:firebase_test/features/home/domain/repos/student_repo.dart';
import 'package:meta/meta.dart';

part 'add_students_state.dart';

class AddStudentsCubit extends Cubit<AddStudentsState> {
  AddStudentsCubit(this.studentRepo) : super(AddStudentsInitial());
  final StudentRepo studentRepo;
  Future<void> addStudent(StudentEntity student) async {
    emit(AddStudentsLoading());

    var result = await studentRepo.addStudent(studentInputEntity: student);
    result.fold(
      (l) => emit(AddStudentsFailure(l.message)),
      (r) => emit(AddStudentsSucess(student)),
    );
  }
}
