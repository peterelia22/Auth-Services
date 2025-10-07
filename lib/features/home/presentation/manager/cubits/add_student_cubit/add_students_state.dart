part of 'add_students_cubit.dart';

@immutable
sealed class AddStudentsState {}

final class AddStudentsInitial extends AddStudentsState {}

final class AddStudentsLoading extends AddStudentsState {}

final class AddStudentsSucess extends AddStudentsState {
  final StudentEntity studentEntity;

  AddStudentsSucess(this.studentEntity);
}

final class AddStudentsFailure extends AddStudentsState {
  final String errMessage;

  AddStudentsFailure(this.errMessage);
}
