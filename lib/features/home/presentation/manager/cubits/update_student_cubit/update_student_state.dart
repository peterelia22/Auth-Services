part of 'update_student_cubit.dart';

sealed class UpdateStudentState extends Equatable {
  const UpdateStudentState();

  @override
  List<Object> get props => [];
}

final class UpdateStudentInitial extends UpdateStudentState {}

final class UpdateStudentLoading extends UpdateStudentState {}

final class UpdateStudentSuccess extends UpdateStudentState {
  final StudentEntity student;

  const UpdateStudentSuccess(this.student);
}

final class UpdateStudentFailure extends UpdateStudentState {
  final String message;

  const UpdateStudentFailure(this.message);
}
