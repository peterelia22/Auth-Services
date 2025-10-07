import 'dart:developer';
import 'package:firebase_test/core/widgets/custom_button.dart';
import 'package:firebase_test/core/widgets/custom_text_field.dart';
import 'package:firebase_test/features/home/domain/entities/student_entity.dart';
import 'package:firebase_test/features/home/presentation/manager/cubits/add_student_cubit/add_students_cubit.dart';
import 'package:firebase_test/features/home/presentation/views/students_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddStudentForm extends StatefulWidget {
  const AddStudentForm({super.key});

  @override
  State<AddStudentForm> createState() => _AddStudentFormState();
}

class _AddStudentFormState extends State<AddStudentForm> {
  late String studentName;
  late num id;
  late bool status = false;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AddStudentsCubit, AddStudentsState>(
      listener: (context, state) {
        if (state is AddStudentsSucess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Student Added Successfully'),
              backgroundColor: Colors.green,
            ),
          );
          formKey.currentState?.reset();
          setState(() {
            status = false;
          });
        } else if (state is AddStudentsFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errMessage),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      builder: (context, state) {
        return Form(
          key: formKey,
          autovalidateMode: autovalidateMode,
          child: Column(
            children: [
              const SizedBox(height: 12),
              CustomTextFormField(
                onSaved: (value) {
                  studentName = value!;
                },
                hintText: 'Enter Student Name',
                keyboardType: TextInputType.text,
              ),
              const SizedBox(height: 12),
              CustomTextFormField(
                onSaved: (value) {
                  id = num.parse(value!);
                },
                hintText: 'Enter Student ID',
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Student Status (Pass / Fail)',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[800],
                    ),
                  ),
                  Switch(
                    value: status,
                    activeColor: Colors.green,
                    inactiveThumbColor: Colors.red,
                    inactiveTrackColor: Colors.red[200],
                    onChanged: (value) {
                      setState(() {
                        status = value;
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 24),
              state is AddStudentsLoading
                  ? const CircularProgressIndicator()
                  : CustomButton(
                      text: 'Add Student',
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          formKey.currentState!.save();
                          final studentEntity = StudentEntity(
                            studentName: studentName,
                            studentID: id,
                            status: status,
                          );
                          context.read<AddStudentsCubit>().addStudent(
                            studentEntity,
                          );
                        } else {
                          setState(() {
                            autovalidateMode = AutovalidateMode.always;
                          });
                        }
                      },
                    ),
              const SizedBox(height: 24),
              CustomButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => StudentsView()),
                  );
                },
                text: 'Get Students',
              ),
            ],
          ),
        );
      },
    );
  }
}
