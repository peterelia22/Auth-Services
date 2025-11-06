part of 'get_students_cubit.dart';

@immutable
sealed class GetStudentsState {}

final class GetStudentsInitial extends GetStudentsState {}

final class GetStudentsLoading extends GetStudentsState {}

final class GetStudentsSuccess extends GetStudentsState {
  final List<StudentEntity> allStudents;
  final List<StudentEntity> youngStudents;
  final List<StudentEntity> adultStudents;

  GetStudentsSuccess({
    required this.allStudents,
    required this.youngStudents,
    required this.adultStudents,
  });
}

final class GetStudentsFailure extends GetStudentsState {
  final String errMessage;

  GetStudentsFailure(this.errMessage);
}
