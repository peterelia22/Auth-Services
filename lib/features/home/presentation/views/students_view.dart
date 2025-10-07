import 'package:firebase_test/core/srevices/get_it_service.dart';
import 'package:firebase_test/core/widgets/custom_button.dart';
import 'package:firebase_test/features/home/presentation/manager/cubits/get_students_cubit/get_students_cubit.dart';
import 'package:firebase_test/features/home/presentation/views/widgets/student_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StudentsView extends StatelessWidget {
  const StudentsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetStudentsCubit(getIt())..fetchStudents(),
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
              GetStudentsSuccess(students: final students) =>
                students.isEmpty
                    ? const Center(child: Text('No students found'))
                    : RefreshIndicator(
                        onRefresh: () async {
                          await context
                              .read<GetStudentsCubit>()
                              .fetchStudents();
                        },
                        child: ListView.builder(
                          itemCount: students.length,
                          itemBuilder: (context, index) {
                            final student = students[index];
                            return StudentWidget(student: student);
                          },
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
                        context.read<GetStudentsCubit>().fetchStudents();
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
