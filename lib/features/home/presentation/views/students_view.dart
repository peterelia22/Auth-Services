import 'package:firebase_test/core/srevices/get_it_service.dart';
import 'package:firebase_test/core/widgets/custom_button.dart';
import 'package:firebase_test/features/home/domain/repos/student_repo.dart';
import 'package:firebase_test/features/home/presentation/manager/cubits/get_students_cubit/get_students_cubit.dart';
import 'package:firebase_test/features/home/presentation/manager/cubits/update_student_cubit/update_student_cubit.dart';
import 'package:firebase_test/features/home/presentation/manager/cubits/delete_student_cubit/delete_student_cubit.dart';
import 'package:firebase_test/features/home/presentation/views/widgets/student_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StudentsView extends StatelessWidget {
  const StudentsView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              GetStudentsCubit(getIt<StudentRepo>())..fetchStudents(),
        ),
        BlocProvider(
          create: (context) => UpdateStudentCubit(getIt<StudentRepo>()),
        ),
        BlocProvider(
          create: (context) => DeleteStudentCubit(getIt<StudentRepo>()),
        ),
      ],
      child: Scaffold(
        appBar: AppBar(title: const Text('Students List'), centerTitle: true),
        body: BlocBuilder<GetStudentsCubit, GetStudentsState>(
          builder: (context, state) {
            return switch (state) {
              GetStudentsInitial() => const Center(
                child: Text('No students yet'),
              ),
              GetStudentsLoading() => const Center(
                child: CircularProgressIndicator(),
              ),
              GetStudentsSuccess(
                allStudents: final allStudents,
                youngStudents: final youngStudents,
                adultStudents: final adultStudents,
              ) =>
                allStudents.isEmpty
                    ? const Center(child: Text('No students found'))
                    : RefreshIndicator(
                        onRefresh: () async {
                          if (context.mounted) {
                            context.read<GetStudentsCubit>().fetchStudents();
                          }
                        },
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (youngStudents.isNotEmpty) ...[
                                  const Text(
                                    'Young Students (18-20)',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  ListView.builder(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemCount: youngStudents.length,
                                    itemBuilder: (context, index) {
                                      final student = youngStudents[index];
                                      return StudentWidget(
                                        student: student,
                                        documentId: student.id,
                                      );
                                    },
                                  ),
                                  const SizedBox(height: 24),
                                ],
                                if (adultStudents.isNotEmpty) ...[
                                  const Text(
                                    'Adult Students (21-35)',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  ListView.builder(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemCount: adultStudents.length,
                                    itemBuilder: (context, index) {
                                      final student = adultStudents[index];
                                      return StudentWidget(
                                        student: student,
                                        documentId: student.id,
                                      );
                                    },
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ),
              GetStudentsFailure(errMessage: final message) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Error: $message',
                      style: const TextStyle(color: Colors.red),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    CustomButton(
                      onPressed: () {
                        if (context.mounted) {
                          context.read<GetStudentsCubit>().fetchStudents();
                        }
                      },
                      text: 'Try Again',
                    ),
                  ],
                ),
              ),
            };
          },
        ),
      ),
    );
  }
}
