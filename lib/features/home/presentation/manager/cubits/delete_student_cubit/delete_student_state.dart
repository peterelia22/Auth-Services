part of 'delete_student_cubit.dart';

sealed class DeleteStudentState extends Equatable {
  const DeleteStudentState();

  @override
  List<Object> get props => [];
}

final class DeleteStudentInitial extends DeleteStudentState {}

final class DeleteStudentLoading extends DeleteStudentState {}

final class DeleteStudentSuccess extends DeleteStudentState {}

final class DeleteStudentFailure extends DeleteStudentState {
  final String message;

  const DeleteStudentFailure(this.message);
}
