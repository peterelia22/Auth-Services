import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/student_entity.dart';
import '../../manager/cubits/delete_student_cubit/delete_student_cubit.dart';
import '../../manager/cubits/get_students_cubit/get_students_cubit.dart';
import '../../manager/cubits/update_student_cubit/update_student_cubit.dart';
import 'edit_student_bottom_sheet.dart';

class StudentWidget extends StatelessWidget {
  final StudentEntity student;
  final String documentId;

  const StudentWidget({
    super.key,
    required this.student,
    required this.documentId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocListener<DeleteStudentCubit, DeleteStudentState>(
      listener: (context, state) {
        if (state is DeleteStudentSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Student Deleted Successfully'),
              backgroundColor: Colors.green,
            ),
          );
          context.read<GetStudentsCubit>().fetchStudents();
        } else if (state is DeleteStudentFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: Colors.red),
          );
        }
      },
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 3,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    student.status ? Icons.check_circle : Icons.cancel,
                    color: student.status ? Colors.green : Colors.red,
                    size: 32,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          student.studentName,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'ID: ${student.studentID}',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[700],
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Age: ${student.age} years',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[700],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Text(
                    student.status ? 'Pass' : 'Fail',
                    style: TextStyle(
                      color: student.status ? Colors.green : Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  const Icon(Icons.person, color: Colors.blueGrey, size: 22),
                  const SizedBox(width: 8),
                  Text(
                    'Gender: ${student.isMale ? 'Male' : 'Female'}',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              if (student.favouriteSubjects.isNotEmpty) ...[
                Row(
                  children: const [
                    Icon(Icons.book, color: Colors.deepPurple, size: 22),
                    SizedBox(width: 8),
                    Text(
                      'Favourite Subjects:',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: student.favouriteSubjects
                      .map(
                        (subject) => Chip(
                          label: Text(subject),
                          backgroundColor: Colors.deepPurple[50],
                          labelStyle: const TextStyle(
                            color: Colors.deepPurple,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],

              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton.icon(
                    onPressed: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(20),
                          ),
                        ),
                        builder: (dialogContext) {
                          final updateCubit = context
                              .read<UpdateStudentCubit>();
                          return MultiBlocProvider(
                            providers: [
                              BlocProvider<UpdateStudentCubit>.value(
                                value: updateCubit,
                              ),
                              BlocProvider<GetStudentsCubit>.value(
                                value: context.read<GetStudentsCubit>(),
                              ),
                            ],
                            child: EditStudentBottomSheet(
                              student: student,
                              documentId: documentId,
                            ),
                          );
                        },
                      );
                    },
                    icon: const Icon(Icons.edit, color: Colors.blue),
                    label: const Text(
                      'Edit',
                      style: TextStyle(color: Colors.blue),
                    ),
                  ),
                  const SizedBox(width: 8),
                  TextButton.icon(
                    onPressed: () {
                      _showDeleteConfirmationDialog(context);
                    },
                    icon: const Icon(Icons.delete, color: Colors.red),
                    label: const Text(
                      'Delete',
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDeleteConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Delete Student'),
          content: Text(
            'Are you sure you want to delete ${student.studentName}?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                context.read<DeleteStudentCubit>().deleteStudent(
                  documentId: documentId,
                );
                Navigator.of(dialogContext).pop();
              },
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }
}
