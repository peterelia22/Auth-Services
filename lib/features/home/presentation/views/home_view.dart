import 'package:firebase_test/core/srevices/get_it_service.dart';
import 'package:firebase_test/features/home/domain/repos/student_repo.dart';
import 'package:firebase_test/features/home/presentation/manager/cubits/add_student_cubit/add_students_cubit.dart';
import 'package:firebase_test/features/home/presentation/views/widgets/add_student_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(centerTitle: true, title: const Text('Add Student')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: BlocProvider(
            create: (context) => AddStudentsCubit(getIt.get<StudentRepo>()),
            child: const AddStudentForm(),
          ),
        ),
      ),
    );
  }
}
